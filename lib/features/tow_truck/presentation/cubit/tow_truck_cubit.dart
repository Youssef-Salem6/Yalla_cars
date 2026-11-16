import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_sos_request_usecase.dart';
import 'tow_truck_state.dart';

class TowTruckCubit extends Cubit<TowTruckState> {
  final CreateSosRequestUseCase _createSosRequestUseCase;

  TowTruckCubit(this._createSosRequestUseCase)
      : super(const TowTruckInitial());

  Future<void> triggerSos({
    required double pickupLat,
    required double pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    String? notes,
  }) async {
    emit(const TowTruckLoading());
    final result = await _createSosRequestUseCase(
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropoffLat: dropoffLat,
      dropoffLng: dropoffLng,
      notes: notes,
    );
    result.fold(
      (failure) => emit(TowTruckError(failure.message)),
      (request) => emit(TowTruckSosActive(request)),
    );
  }
}

