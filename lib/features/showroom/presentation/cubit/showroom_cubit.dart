import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/body_style_entity.dart';
import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/car_model_entity.dart';
import '../../domain/usecases/get_body_styles_usecase.dart';
import '../../domain/usecases/get_brands_usecase.dart';
import '../../domain/usecases/get_showroom_cars_usecase.dart';
import 'showroom_state.dart';

class ShowroomCubit extends Cubit<ShowroomState> {
  final GetBodyStylesUseCase getBodyStylesUseCase;
  final GetBrandsUseCase getBrandsUseCase;
  final GetShowroomCarsUseCase getShowroomCarsUseCase;

  ShowroomCubit({
    required this.getBodyStylesUseCase,
    required this.getBrandsUseCase,
    required this.getShowroomCarsUseCase,
  }) : super(const ShowroomState());

  /// Loads showroom catalog (Body styles, brands, and cars feed).
  Future<void> loadShowroom() async {
    emit(state.copyWith(status: ShowroomStatus.loading));

    final bodyStylesResult = await getBodyStylesUseCase();
    final brandsResult = await getBrandsUseCase();
    final carsResult = await getShowroomCarsUseCase();

    final List<BodyStyleEntity> bodyStyles = bodyStylesResult.fold(
      (_) => state.bodyStyles,
      (r) => r,
    );
    final List<BrandEntity> brands = brandsResult.fold(
      (_) => state.brands,
      (r) => r,
    );
    final List<CarModelEntity> cars = carsResult.fold(
      (_) => state.allCars,
      (r) => r,
    );

    final filtered = _applyFilters(
      cars: cars,
      bodyStyleSlug: state.selectedBodyStyleSlug,
      brandSlug: state.selectedBrandSlug,
      query: state.searchQuery,
      sortBy: state.sortBy,
    );

    emit(
      state.copyWith(
        status: ShowroomStatus.loaded,
        bodyStyles: bodyStyles,
        brands: brands,
        allCars: cars,
        displayedCars: filtered,
      ),
    );
  }

  /// Selects or deselects body style filter carousel.
  void selectBodyStyle(String? slug) {
    final nextSlug = state.selectedBodyStyleSlug == slug ? null : slug;
    final filtered = _applyFilters(
      cars: state.allCars,
      bodyStyleSlug: nextSlug,
      brandSlug: state.selectedBrandSlug,
      query: state.searchQuery,
      sortBy: state.sortBy,
    );

    emit(
      state.copyWith(
        selectedBodyStyleSlug: () => nextSlug,
        displayedCars: filtered,
      ),
    );
  }

  /// Selects or deselects a manufacturer brand card.
  void selectBrand(String? slug) {
    final nextSlug = state.selectedBrandSlug == slug ? null : slug;
    final filtered = _applyFilters(
      cars: state.allCars,
      bodyStyleSlug: state.selectedBodyStyleSlug,
      brandSlug: nextSlug,
      query: state.searchQuery,
      sortBy: state.sortBy,
    );

    emit(
      state.copyWith(
        selectedBrandSlug: () => nextSlug,
        displayedCars: filtered,
      ),
    );
  }

  /// Real-time search query update across brand, model, and segment.
  void updateSearch(String query) {
    final filtered = _applyFilters(
      cars: state.allCars,
      bodyStyleSlug: state.selectedBodyStyleSlug,
      brandSlug: state.selectedBrandSlug,
      query: query,
      sortBy: state.sortBy,
    );

    emit(
      state.copyWith(
        searchQuery: query,
        displayedCars: filtered,
      ),
    );
  }

  /// Switches sorting criteria ('newest', 'price_asc', 'price_desc').
  void changeSort(String sortBy) {
    final filtered = _applyFilters(
      cars: state.allCars,
      bodyStyleSlug: state.selectedBodyStyleSlug,
      brandSlug: state.selectedBrandSlug,
      query: state.searchQuery,
      sortBy: sortBy,
    );

    emit(
      state.copyWith(
        sortBy: sortBy,
        displayedCars: filtered,
      ),
    );
  }

  /// Clears active filters and restores full catalog.
  void resetFilters() {
    final filtered = _applyFilters(
      cars: state.allCars,
      bodyStyleSlug: null,
      brandSlug: null,
      query: '',
      sortBy: 'newest',
    );

    emit(
      state.copyWith(
        selectedBodyStyleSlug: () => null,
        selectedBrandSlug: () => null,
        searchQuery: '',
        sortBy: 'newest',
        displayedCars: filtered,
      ),
    );
  }

  List<CarModelEntity> _applyFilters({
    required List<CarModelEntity> cars,
    required String? bodyStyleSlug,
    required String? brandSlug,
    required String query,
    required String sortBy,
  }) {
    var result = List<CarModelEntity>.from(cars);

    // Filter by Brand
    if (brandSlug != null && brandSlug.isNotEmpty) {
      result = result
          .where(
            (c) => c.brandSlug.toLowerCase() == brandSlug.toLowerCase(),
          )
          .toList();
    }

    // Filter by Body Style
    if (bodyStyleSlug != null && bodyStyleSlug.isNotEmpty) {
      result = result.where((c) {
        final bEn = c.bodyStyleEn.toLowerCase();
        final target = bodyStyleSlug.toLowerCase();
        if (target == 'sedans' && bEn.contains('sedan')) return true;
        if (target == 'suvs' && bEn.contains('suv')) return true;
        if (target == 'coupes' && bEn.contains('coupe')) return true;
        if (target == 'hatchbacks' && bEn.contains('hatchback')) return true;
        return bEn == target;
      }).toList();
    }

    // Filter by search query
    if (query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      result = result.where((c) {
        return c.name.toLowerCase().contains(q) ||
            c.nameEn.toLowerCase().contains(q) ||
            c.brandName.toLowerCase().contains(q) ||
            c.segment.toLowerCase().contains(q) ||
            c.bodyStyle.toLowerCase().contains(q);
      }).toList();
    }

    // Sort
    if (sortBy == 'price_asc') {
      result.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortBy == 'price_desc') {
      result.sort((a, b) => b.price.compareTo(a.price));
    } else {
      result.sort((a, b) => b.year.compareTo(a.year));
    }

    return result;
  }
}
