import 'package:equatable/equatable.dart';
import '../../domain/entities/service_location_entity.dart';

abstract class MapServicesState extends Equatable {
  const MapServicesState();

  @override
  List<Object?> get props => [];
}

class MapServicesInitial extends MapServicesState {
  const MapServicesInitial();
}

class MapServicesLoading extends MapServicesState {
  const MapServicesLoading();
}

class MapServicesLoaded extends MapServicesState {
  final List<ServiceLocationEntity> locations;
  final ServicePointCategory? selectedCategory;

  const MapServicesLoaded({
    required this.locations,
    this.selectedCategory,
  });

  @override
  List<Object?> get props => [locations, selectedCategory];
}

class MapServicesError extends MapServicesState {
  final String message;

  const MapServicesError(this.message);

  @override
  List<Object?> get props => [message];
}

