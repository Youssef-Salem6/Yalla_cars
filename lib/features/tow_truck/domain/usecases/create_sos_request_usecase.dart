import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/tow_request_entity.dart';
import '../repositories/tow_truck_repository.dart';

class CreateSosRequestUseCase {
  final TowTruckRepository _repository;

  const CreateSosRequestUseCase(this._repository);

  Future<Either<Failure, TowRequestEntity>> call({
    required double pickupLat,
    required double pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    String? notes,
  }) {
    return _repository.createSosRequest(
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropoffLat: dropoffLat,
      dropoffLng: dropoffLng,
      notes: notes,
    );
  }
}

