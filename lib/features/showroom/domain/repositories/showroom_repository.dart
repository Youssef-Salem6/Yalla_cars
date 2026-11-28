import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/body_style_entity.dart';
import '../entities/brand_entity.dart';
import '../entities/car_model_entity.dart';
import '../entities/explore_result_entity.dart';
import '../entities/model_detail_entity.dart';
import '../entities/trim_detail_entity.dart';

abstract class ShowroomRepository {
  /// Fetches unified showroom exploration data (bodyStyles, brands, models, totalCount)
  /// with optional server-side filtering by bodyStyle and brand.
  Future<Either<Failure, ExploreResultEntity>> getExplore({
    String? bodyStyle,
    String? brand,
    int modelsLimit = 20,
    String modelsMode = 'sample',
  });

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

  /// Fetches published model metadata, years, trims, and comparisons.
  Future<Either<Failure, ModelDetailEntity>> getModelDetails(String modelSlug);

  /// Fetches complete trim specifications, media gallery, facts, and video review.
  Future<Either<Failure, TrimDetailEntity>> getTrimDetails(String trimSlug);
}
