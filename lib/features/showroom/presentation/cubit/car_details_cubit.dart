import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_model_details_usecase.dart';
import '../../domain/usecases/get_trim_details_usecase.dart';
import 'car_details_state.dart';

class CarDetailsCubit extends Cubit<CarDetailsState> {
  final GetModelDetailsUseCase getModelDetailsUseCase;
  final GetTrimDetailsUseCase getTrimDetailsUseCase;

  CarDetailsCubit({
    required this.getModelDetailsUseCase,
    required this.getTrimDetailsUseCase,
  }) : super(const CarDetailsState());

  Future<void> loadCarDetails(String modelSlug, {String? initialTrimSlug}) async {
    emit(state.copyWith(
      status: CarDetailsStatus.loading,
      errorMessage: null,
    ));

    // 1. Fetch Model Data (API 1)
    final modelResult = await getModelDetailsUseCase(modelSlug);

    await modelResult.fold(
      (failure) async {
        emit(state.copyWith(
          status: CarDetailsStatus.error,
          errorMessage: failure.message,
        ));
      },
      (model) async {
        int year = 2024;
        String trimSlug = initialTrimSlug ?? model.defaultTrimSlug;

        if (model.years.isNotEmpty) {
          year = model.years.first.year;
          if (trimSlug.isEmpty && model.years.first.trims.isNotEmpty) {
            trimSlug = model.years.first.trims.first.slug;
          }
        }

        emit(state.copyWith(
          status: CarDetailsStatus.loaded,
          model: model,
          selectedYear: year,
          selectedTrimSlug: trimSlug,
          isTrimLoading: true,
          selectedMediaIndex: 0,
        ));

        // 2. Fetch Trim Data (API 2)
        if (trimSlug.isNotEmpty) {
          await _fetchTrimData(trimSlug);
        } else {
          emit(state.copyWith(isTrimLoading: false));
        }
      },
    );
  }

  Future<void> _fetchTrimData(String trimSlug) async {
    final trimResult = await getTrimDetailsUseCase(trimSlug);

    trimResult.fold(
      (failure) {
        emit(state.copyWith(
          isTrimLoading: false,
          errorMessage: failure.message,
        ));
      },
      (trim) {
        emit(state.copyWith(
          trim: trim,
          isTrimLoading: false,
          selectedTrimSlug: trimSlug,
          selectedMediaIndex: 0,
        ));
      },
    );
  }

  Future<void> selectYear(int year) async {
    if (state.selectedYear == year || state.model == null) return;

    final matchingYear = state.model!.years.firstWhere(
      (y) => y.year == year,
      orElse: () => state.model!.years.first,
    );

    final newTrimSlug = matchingYear.trims.isNotEmpty
        ? matchingYear.trims.first.slug
        : state.selectedTrimSlug;

    emit(state.copyWith(
      selectedYear: year,
      selectedTrimSlug: newTrimSlug,
      isTrimLoading: true,
    ));

    if (newTrimSlug.isNotEmpty) {
      await _fetchTrimData(newTrimSlug);
    }
  }

  Future<void> selectTrim(String trimSlug) async {
    if (state.selectedTrimSlug == trimSlug) return;

    emit(state.copyWith(
      selectedTrimSlug: trimSlug,
      isTrimLoading: true,
    ));

    await _fetchTrimData(trimSlug);
  }

  void selectMediaIndex(int index) {
    emit(state.copyWith(selectedMediaIndex: index));
  }

  void toggleFavorite() {
    emit(state.copyWith(isFavorite: !state.isFavorite));
  }
}
