import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/car_spec_entity.dart';
import '../../domain/repositories/car_catalog_repository.dart';
import '../datasources/car_catalog_remote_datasource.dart';

class CarCatalogRepositoryImpl implements CarCatalogRepository {
  final CarCatalogRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const CarCatalogRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<CarSpecEntity>>> getCarCatalog({
    String? query,
    String? brand,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getCarCatalog(
        query: query,
        brand: brand,
      );
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, CarSpecEntity>> getCarDetails(String id) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final model = await _remoteDataSource.getCarDetails(id);
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
