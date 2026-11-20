import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../domain/entities/body_style_entity.dart';
import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/car_model_entity.dart';
import '../../domain/repositories/showroom_repository.dart';
import '../datasources/showroom_remote_datasource.dart';

class ShowroomRepositoryImpl implements ShowroomRepository {
  final ShowroomRemoteDataSource _remoteDataSource;

  const ShowroomRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<BodyStyleEntity>>> getBodyStyles() async {
    try {
      final models = await _remoteDataSource.getBodyStyles();
      return Right(models);
    } catch (e) {
      return Left(ServerFailure(message: 'فشل في تحميل هياكل السيارات: $e'));
    }
  }

  @override
  Future<Either<Failure, List<BrandEntity>>> getBrands() async {
    try {
      final brands = await _remoteDataSource.getBrands();
      return Right(brands);
    } catch (e) {
      return Left(ServerFailure(message: 'فشل في تحميل ماركات السيارات: $e'));
    }
  }

  @override
  Future<Either<Failure, List<CarModelEntity>>> getBrandModels(
    String brandSlug,
  ) async {
    try {
      final cars = await _remoteDataSource.getBrandModels(brandSlug);
      return Right(cars);
    } catch (e) {
      return Left(
        ServerFailure(message: 'فشل في تحميل سيارات الماركة المختارة: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, List<CarModelEntity>>> getShowroomCars({
    String? query,
    String? bodyStyleSlug,
    String? brandSlug,
    String? sortBy,
  }) async {
    try {
      List<CarModelEntity> cars;
      if (brandSlug != null && brandSlug.isNotEmpty) {
        cars = await _remoteDataSource.getBrandModels(brandSlug);
      } else {
        cars = await _remoteDataSource.getAllCars();
      }

      // Filter by bodyStyle if set
      if (bodyStyleSlug != null && bodyStyleSlug.isNotEmpty) {
        cars = cars.where((c) {
          final bEn = c.bodyStyleEn.toLowerCase();
          final target = bodyStyleSlug.toLowerCase();
          if (target == 'sedans' && bEn.contains('sedan')) return true;
          if (target == 'suvs' && bEn.contains('suv')) return true;
          if (target == 'coupes' && bEn.contains('coupe')) return true;
          if (target == 'hatchbacks' && bEn.contains('hatchback')) return true;
          return bEn == target;
        }).toList();
      }

      // Filter by search query if set
      if (query != null && query.trim().isNotEmpty) {
        final q = query.trim().toLowerCase();
        cars = cars.where((c) {
          return c.name.toLowerCase().contains(q) ||
              c.nameEn.toLowerCase().contains(q) ||
              c.brandName.toLowerCase().contains(q) ||
              c.segment.toLowerCase().contains(q) ||
              c.bodyStyle.toLowerCase().contains(q);
        }).toList();
      }

      // Sort
      if (sortBy == 'price_asc') {
        cars.sort((a, b) => a.price.compareTo(b.price));
      } else if (sortBy == 'price_desc') {
        cars.sort((a, b) => b.price.compareTo(a.price));
      } else {
        // Newest / default: by year descending
        cars.sort((a, b) => b.year.compareTo(a.year));
      }

      return Right(cars);
    } catch (e) {
      return Left(
        ServerFailure(message: 'فشل في تحميل السيارات المتاحة بالمعرض: $e'),
      );
    }
  }
}
