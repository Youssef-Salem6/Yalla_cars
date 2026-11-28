import 'package:equatable/equatable.dart';
import '../../domain/entities/body_style_entity.dart';
import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/car_model_entity.dart';

enum ShowroomStatus {
  initial,
  loading,
  loaded,
  error,
}

class ShowroomState extends Equatable {
  final ShowroomStatus status;
  final List<BodyStyleEntity> bodyStyles;
  final List<BrandEntity> brands;
  final List<CarModelEntity> allCars;
  final List<CarModelEntity> displayedCars;
  final String? selectedBodyStyleSlug;
  final String? selectedBrandSlug;
  final String searchQuery;
  final String sortBy;
  final int totalCarsCount;
  final String? errorMessage;

  const ShowroomState({
    this.status = ShowroomStatus.initial,
    this.bodyStyles = const [],
    this.brands = const [],
    this.allCars = const [],
    this.displayedCars = const [],
    this.selectedBodyStyleSlug,
    this.selectedBrandSlug,
    this.searchQuery = '',
    this.sortBy = 'newest',
    this.totalCarsCount = 0,
    this.errorMessage,
  });

  bool get isLoading => status == ShowroomStatus.loading;
  bool get isLoaded => status == ShowroomStatus.loaded;
  bool get hasActiveFilter =>
      selectedBodyStyleSlug != null ||
      selectedBrandSlug != null ||
      searchQuery.trim().isNotEmpty;

  int get availableCarsCount =>
      totalCarsCount > 0 ? totalCarsCount : displayedCars.length;

  ShowroomState copyWith({
    ShowroomStatus? status,
    List<BodyStyleEntity>? bodyStyles,
    List<BrandEntity>? brands,
    List<CarModelEntity>? allCars,
    List<CarModelEntity>? displayedCars,
    String? Function()? selectedBodyStyleSlug,
    String? Function()? selectedBrandSlug,
    String? searchQuery,
    String? sortBy,
    int? totalCarsCount,
    String? Function()? errorMessage,
  }) {
    return ShowroomState(
      status: status ?? this.status,
      bodyStyles: bodyStyles ?? this.bodyStyles,
      brands: brands ?? this.brands,
      allCars: allCars ?? this.allCars,
      displayedCars: displayedCars ?? this.displayedCars,
      selectedBodyStyleSlug: selectedBodyStyleSlug != null
          ? selectedBodyStyleSlug()
          : this.selectedBodyStyleSlug,
      selectedBrandSlug: selectedBrandSlug != null
          ? selectedBrandSlug()
          : this.selectedBrandSlug,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: sortBy ?? this.sortBy,
      totalCarsCount: totalCarsCount ?? this.totalCarsCount,
      errorMessage:
          errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        bodyStyles,
        brands,
        allCars,
        displayedCars,
        selectedBodyStyleSlug,
        selectedBrandSlug,
        searchQuery,
        sortBy,
        totalCarsCount,
        errorMessage,
      ];
}
