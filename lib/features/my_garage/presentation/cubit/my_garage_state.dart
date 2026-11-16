import 'package:equatable/equatable.dart';
import '../../domain/entities/garage_vehicle_entity.dart';

abstract class MyGarageState extends Equatable {
  const MyGarageState();

  @override
  List<Object?> get props => [];
}

class MyGarageInitial extends MyGarageState {
  const MyGarageInitial();
}

class MyGarageLoading extends MyGarageState {
  const MyGarageLoading();
}

class MyGarageLoaded extends MyGarageState {
  final List<GarageVehicleEntity> vehicles;

  const MyGarageLoaded(this.vehicles);

  @override
  List<Object?> get props => [vehicles];
}

class AiDoctorDiagnosisReady extends MyGarageState {
  final String diagnosis;

  const AiDoctorDiagnosisReady(this.diagnosis);

  @override
  List<Object?> get props => [diagnosis];
}

class MyGarageError extends MyGarageState {
  final String message;

  const MyGarageError(this.message);

  @override
  List<Object?> get props => [message];
}

