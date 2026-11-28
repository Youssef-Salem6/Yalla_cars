import 'package:equatable/equatable.dart';
import '../../domain/entities/model_detail_entity.dart';
import '../../domain/entities/trim_detail_entity.dart';

enum CarDetailsStatus { initial, loading, loaded, error }

class CarDetailsState extends Equatable {
  final CarDetailsStatus status;
  final ModelDetailEntity? model;
  final TrimDetailEntity? trim;
  final int selectedYear;
  final String selectedTrimSlug;
  final int selectedMediaIndex;
  final bool isTrimLoading;
  final bool isFavorite;
  final String? errorMessage;

  const CarDetailsState({
    this.status = CarDetailsStatus.initial,
    this.model,
    this.trim,
    this.selectedYear = 2024,
    this.selectedTrimSlug = '',
    this.selectedMediaIndex = 0,
    this.isTrimLoading = false,
    this.isFavorite = false,
    this.errorMessage,
  });

  bool get isLoading => status == CarDetailsStatus.loading;
  bool get isLoaded => status == CarDetailsStatus.loaded;
  bool get hasError => status == CarDetailsStatus.error;

  CarDetailsState copyWith({
    CarDetailsStatus? status,
    ModelDetailEntity? model,
    TrimDetailEntity? trim,
    int? selectedYear,
    String? selectedTrimSlug,
    int? selectedMediaIndex,
    bool? isTrimLoading,
    bool? isFavorite,
    String? errorMessage,
  }) {
    return CarDetailsState(
      status: status ?? this.status,
      model: model ?? this.model,
      trim: trim ?? this.trim,
      selectedYear: selectedYear ?? this.selectedYear,
      selectedTrimSlug: selectedTrimSlug ?? this.selectedTrimSlug,
      selectedMediaIndex: selectedMediaIndex ?? this.selectedMediaIndex,
      isTrimLoading: isTrimLoading ?? this.isTrimLoading,
      isFavorite: isFavorite ?? this.isFavorite,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        model,
        trim,
        selectedYear,
        selectedTrimSlug,
        selectedMediaIndex,
        isTrimLoading,
        isFavorite,
        errorMessage,
      ];
}
