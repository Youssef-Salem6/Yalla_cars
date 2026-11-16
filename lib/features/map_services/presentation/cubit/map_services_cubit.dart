import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/service_location_entity.dart';
import '../../domain/usecases/get_nearby_services_usecase.dart';
import 'map_services_state.dart';

class MapServicesCubit extends Cubit<MapServicesState> {
  final GetNearbyServicesUseCase _getNearbyServicesUseCase;

  MapServicesCubit(this._getNearbyServicesUseCase)
      : super(const MapServicesInitial());

  Future<void> loadNearbyServices({
    double latitude = 30.0444,
    double longitude = 31.2357,
    ServicePointCategory? category,
  }) async {
    emit(const MapServicesLoading());
    final result = await _getNearbyServicesUseCase(
      latitude: latitude,
      longitude: longitude,
      category: category,
    );
    result.fold(
      (failure) => emit(MapServicesError(failure.message)),
      (locations) => emit(
        MapServicesLoaded(
          locations: locations,
          selectedCategory: category,
        ),
      ),
    );
  }
}

