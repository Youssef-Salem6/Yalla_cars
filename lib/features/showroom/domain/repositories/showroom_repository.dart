import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/body_style_entity.dart';
import '../entities/brand_entity.dart';
import '../entities/car_model_entity.dart';

abstract class ShowroomRepository {
  /// Fetches vehicle body styles for the top carousel.
  Future<Either<Failure, List<BodyStyleEntity>>> getBodyStyles();

  /// Fetches vehicle manufacturers for the brands bar.
  Future<Either<Failure, List<BrandEntity>>> getBrands();

  /// Fetches published car models for a specific brand.
  Future<Either<Failure, List<CarModelEntity>>> getBrandModels(String brandSlug);

  /// Fetches showroom cars with optional filtering and sorting.
  Future<Either<Failure, List<CarModelEntity>>> getShowroomCars({
    String? query,
    String? bodyStyleSlug,
    String? brandSlug,
    String? sortBy,
  });
}
