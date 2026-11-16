import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/garage_vehicle_entity.dart';
import '../repositories/my_garage_repository.dart';

class GetGarageVehiclesUseCase {
  final MyGarageRepository _repository;

  const GetGarageVehiclesUseCase(this._repository);

  Future<Either<Failure, List<GarageVehicleEntity>>> call() {
    return _repository.getGarageVehicles();
  }
}

class DiagnoseWithAiDoctorUseCase {
  final MyGarageRepository _repository;

  const DiagnoseWithAiDoctorUseCase(this._repository);

  Future<Either<Failure, String>> call({
    required String vehicleId,
    required String symptoms,
  }) {
    return _repository.diagnoseWithAiDoctor(
      vehicleId: vehicleId,
      symptoms: symptoms,
    );
  }
}

