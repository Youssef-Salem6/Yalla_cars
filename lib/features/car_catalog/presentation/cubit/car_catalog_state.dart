import 'package:equatable/equatable.dart';
import '../../domain/entities/car_spec_entity.dart';

abstract class CarCatalogState extends Equatable {
  const CarCatalogState();

  @override
  List<Object?> get props => [];
}

class CarCatalogInitial extends CarCatalogState {
  const CarCatalogInitial();
}

class CarCatalogLoading extends CarCatalogState {
  const CarCatalogLoading();
}

class CarCatalogLoaded extends CarCatalogState {
  final List<CarSpecEntity> cars;

  const CarCatalogLoaded(this.cars);

  @override
  List<Object?> get props => [cars];
}

class CarDetailsLoaded extends CarCatalogState {
  final CarSpecEntity car;

  const CarDetailsLoaded(this.car);

  @override
  List<Object?> get props => [car];
}

class CarCatalogError extends CarCatalogState {
  final String message;

  const CarCatalogError(this.message);

  @override
  List<Object?> get props => [message];
}

