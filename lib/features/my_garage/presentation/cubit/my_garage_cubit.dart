import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_garage_vehicles_usecase.dart';
import 'my_garage_state.dart';

class MyGarageCubit extends Cubit<MyGarageState> {
  final GetGarageVehiclesUseCase _getGarageVehiclesUseCase;
  final DiagnoseWithAiDoctorUseCase _diagnoseWithAiDoctorUseCase;

  MyGarageCubit({
    required this._getGarageVehiclesUseCase,
    required this._diagnoseWithAiDoctorUseCase,
  }) : super(const MyGarageInitial());

  Future<void> loadVehicles() async {
    emit(const MyGarageLoading());
    final result = await _getGarageVehiclesUseCase();
    result.fold(
      (failure) => emit(MyGarageError(failure.message)),
      (vehicles) => emit(MyGarageLoaded(vehicles)),
    );
  }

  Future<void> runAiDoctor({
    required String vehicleId,
    required String symptoms,
  }) async {
    emit(const MyGarageLoading());
    final result = await _diagnoseWithAiDoctorUseCase(
      vehicleId: vehicleId,
      symptoms: symptoms,
    );
    result.fold(
      (failure) => emit(MyGarageError(failure.message)),
      (diagnosis) => emit(AiDoctorDiagnosisReady(diagnosis)),
    );
  }
}
