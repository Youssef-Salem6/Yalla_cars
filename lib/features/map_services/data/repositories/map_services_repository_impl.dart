import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/service_location_entity.dart';
import '../../domain/repositories/map_services_repository.dart';
import '../datasources/map_services_remote_datasource.dart';

class MapServicesRepositoryImpl implements MapServicesRepository {
  final MapServicesRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const MapServicesRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<ServiceLocationEntity>>> getNearbyServices({
    required double latitude,
    required double longitude,
    ServicePointCategory? category,
    double radiusKm = 15,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final categoryKey = switch (category) {
        ServicePointCategory.fuelEvStation => 'fuel_ev',
        ServicePointCategory.spareParts => 'spare_parts',
        ServicePointCategory.carWash => 'car_wash',
        ServicePointCategory.workshop => 'workshop',
        null => null,
      };
      final models = await _remoteDataSource.getNearbyServices(
        latitude: latitude,
        longitude: longitude,
        category: categoryKey,
        radiusKm: radiusKm,
      );
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
