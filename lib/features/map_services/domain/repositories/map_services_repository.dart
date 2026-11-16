import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/service_location_entity.dart';

abstract class MapServicesRepository {
  Future<Either<Failure, List<ServiceLocationEntity>>> getNearbyServices({
    required double latitude,
    required double longitude,
    ServicePointCategory? category,
    double radiusKm = 15,
  });
}

