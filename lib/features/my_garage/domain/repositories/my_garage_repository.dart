import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/garage_vehicle_entity.dart';

abstract class MyGarageRepository {
  Future<Either<Failure, List<GarageVehicleEntity>>> getGarageVehicles();
  Future<Either<Failure, String>> diagnoseWithAiDoctor({
    required String vehicleId,
    required String symptoms,
  });
}

