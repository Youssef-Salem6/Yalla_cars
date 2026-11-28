import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/body_style_entity.dart';
import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/car_model_entity.dart';
import '../../domain/usecases/get_body_styles_usecase.dart';
import '../../domain/usecases/get_brands_usecase.dart';
import '../../domain/usecases/get_explore_usecase.dart';
import '../../domain/usecases/get_showroom_cars_usecase.dart';
import 'showroom_state.dart';

class ShowroomCubit extends Cubit<ShowroomState> {
  final GetBodyStylesUseCase? getBodyStylesUseCase;
  final GetBrandsUseCase? getBrandsUseCase;
  final GetShowroomCarsUseCase? getShowroomCarsUseCase;
  final GetExploreUseCase? getExploreUseCase;

  ShowroomCubit({
    this.getBodyStylesUseCase,
    this.getBrandsUseCase,
    this.getShowroomCarsUseCase,
    this.getExploreUseCase,
  }) : super(const ShowroomState());

  /// Loads showroom catalog (Body styles, brands, and cars feed).
  Future<void> loadShowroom() async {
    emit(state.copyWith(status: ShowroomStatus.loading));

    if (getExploreUseCase != null) {
      final result = await getExploreUseCase!(
        bodyStyle: state.selectedBodyStyleSlug,
        brand: state.selectedBrandSlug,
      );

      result.fold(
        (failure) => emit(
          state.copyWith(
            status: ShowroomStatus.error,
            errorMessage: () => failure.message,
          ),
        ),
        (explore) {
          final filtered = _applyFilters(
            cars: explore.models,
            bodyStyleSlug: state.selectedBodyStyleSlug,
            brandSlug: state.selectedBrandSlug,
            query: state.searchQuery,
            sortBy: state.sortBy,
          );

          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              bodyStyles: explore.bodyStyles,
              brands: explore.brands,
              allCars: explore.models,
              displayedCars: filtered,
              totalCarsCount: explore.totalMatching,
            ),
          );
        },
      );
      return;
    }

    // Fallback path when getExploreUseCase is not provided
    final bodyStylesResult = getBodyStylesUseCase != null
        ? await getBodyStylesUseCase!()
        : null;
    final brandsResult =
        getBrandsUseCase != null ? await getBrandsUseCase!() : null;
    final carsResult = getShowroomCarsUseCase != null
        ? await getShowroomCarsUseCase!()
        : null;

    final List<BodyStyleEntity> bodyStyles = bodyStylesResult?.fold(
          (_) => state.bodyStyles,
          (r) => r,
        ) ??
        state.bodyStyles;

    final List<BrandEntity> brands = brandsResult?.fold(
          (_) => state.brands,
          (r) => r,
        ) ??
        state.brands;

    final List<CarModelEntity> cars = carsResult?.fold(
          (_) => state.allCars,
          (r) => r,
        ) ??
        state.allCars;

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
        totalCarsCount: cars.length,
      ),
    );
  }

  /// Selects or deselects body style filter carousel.
  Future<void> selectBodyStyle(String? slug) async {
    final nextSlug = state.selectedBodyStyleSlug == slug ? null : slug;

    if (getExploreUseCase != null) {
      emit(
        state.copyWith(
          selectedBodyStyleSlug: () => nextSlug,
          status: ShowroomStatus.loading,
        ),
      );

      final result = await getExploreUseCase!(
        bodyStyle: nextSlug,
        brand: state.selectedBrandSlug,
      );

      result.fold(
        (_) {
          final filtered = _applyFilters(
            cars: state.allCars,
            bodyStyleSlug: nextSlug,
            brandSlug: state.selectedBrandSlug,
            query: state.searchQuery,
            sortBy: state.sortBy,
          );
          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              displayedCars: filtered,
            ),
          );
        },
        (explore) {
          final filtered = _applyFilters(
            cars: explore.models,
            bodyStyleSlug: nextSlug,
            brandSlug: state.selectedBrandSlug,
            query: state.searchQuery,
            sortBy: state.sortBy,
          );
          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              displayedCars: filtered,
              totalCarsCount: explore.totalMatching,
            ),
          );
        },
      );
      return;
    }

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
  Future<void> selectBrand(String? slug) async {
    final nextSlug = state.selectedBrandSlug == slug ? null : slug;

    if (getExploreUseCase != null) {
      emit(
        state.copyWith(
          selectedBrandSlug: () => nextSlug,
          status: ShowroomStatus.loading,
        ),
      );

      final result = await getExploreUseCase!(
        bodyStyle: state.selectedBodyStyleSlug,
        brand: nextSlug,
      );

      result.fold(
        (_) {
          final filtered = _applyFilters(
            cars: state.allCars,
            bodyStyleSlug: state.selectedBodyStyleSlug,
            brandSlug: nextSlug,
            query: state.searchQuery,
            sortBy: state.sortBy,
          );
          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              displayedCars: filtered,
            ),
          );
        },
        (explore) {
          final filtered = _applyFilters(
            cars: explore.models,
            bodyStyleSlug: state.selectedBodyStyleSlug,
            brandSlug: nextSlug,
            query: state.searchQuery,
            sortBy: state.sortBy,
          );
          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              displayedCars: filtered,
              totalCarsCount: explore.totalMatching,
            ),
          );
        },
      );
      return;
    }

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
  Future<void> resetFilters() async {
    if (getExploreUseCase != null) {
      emit(
        state.copyWith(
          selectedBodyStyleSlug: () => null,
          selectedBrandSlug: () => null,
          searchQuery: '',
          sortBy: 'newest',
          status: ShowroomStatus.loading,
        ),
      );

      final result = await getExploreUseCase!();
      result.fold(
        (_) {
          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              displayedCars: state.allCars,
            ),
          );
        },
        (explore) {
          emit(
            state.copyWith(
              status: ShowroomStatus.loaded,
              allCars: explore.models,
              displayedCars: explore.models,
              totalCarsCount: explore.totalMatching,
            ),
          );
        },
      );
      return;
    }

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
        final bAr = c.bodyStyle.toLowerCase();
        final target = bodyStyleSlug.toLowerCase();
        if ((target == 'sedan' || target == 'sedans') &&
            (bEn.contains('sedan') || bAr.contains('سيدان'))) {
          return true;
        }
        if ((target == 'suv' || target == 'suvs') &&
            (bEn.contains('suv') || bAr.contains('دفع رباعي'))) {
          return true;
        }
        if ((target == 'coupe' || target == 'coupes') &&
            (bEn.contains('coupe') || bAr.contains('كوبيه'))) {
          return true;
        }
        if ((target == 'hatchback' || target == 'hatchbacks') &&
            (bEn.contains('hatchback') || bAr.contains('هاتشباك'))) {
          return true;
        }
        if ((target == 'pickup' || target == 'pickups') &&
            (bEn.contains('pickup') || bAr.contains('بيك أب'))) {
          return true;
        }
        if ((target == 'van' || target == 'vans') &&
            (bEn.contains('van') || bAr.contains('فان'))) {
          return true;
        }
        if (target == 'crossover' &&
            (bEn.contains('crossover') || bAr.contains('كروس'))) {
          return true;
        }
        if (target == 'convertible' &&
            (bEn.contains('convertible') || bAr.contains('كابريوليه'))) {
          return true;
        }
        return bEn == target || bAr == target || bEn.contains(target);
      }).toList();
    }

    // Filter by search query
    if (query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      result = result.where((c) {
        return c.name.toLowerCase().contains(q) ||
            c.nameEn.toLowerCase().contains(q) ||
            c.brandName.toLowerCase().contains(q) ||
            c.brandSlug.toLowerCase().contains(q) ||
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
