import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/service_location_entity.dart';
import '../repositories/map_services_repository.dart';

class GetNearbyServicesUseCase {
  final MapServicesRepository _repository;

  const GetNearbyServicesUseCase(this._repository);

  Future<Either<Failure, List<ServiceLocationEntity>>> call({
    required double latitude,
    required double longitude,
    ServicePointCategory? category,
    double radiusKm = 15,
  }) {
    return _repository.getNearbyServices(
      latitude: latitude,
      longitude: longitude,
      category: category,
      radiusKm: radiusKm,
    );
  }
}

