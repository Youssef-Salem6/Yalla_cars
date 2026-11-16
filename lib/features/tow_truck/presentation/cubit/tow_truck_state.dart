import 'package:equatable/equatable.dart';
import '../../domain/entities/tow_request_entity.dart';

abstract class TowTruckState extends Equatable {
  const TowTruckState();

  @override
  List<Object?> get props => [];
}

class TowTruckInitial extends TowTruckState {
  const TowTruckInitial();
}

class TowTruckLoading extends TowTruckState {
  const TowTruckLoading();
}

class TowTruckSosActive extends TowTruckState {
  final TowRequestEntity request;

  const TowTruckSosActive(this.request);

  @override
  List<Object?> get props => [request];
}

class TowTruckError extends TowTruckState {
  final String message;

  const TowTruckError(this.message);

  @override
  List<Object?> get props => [message];
}

