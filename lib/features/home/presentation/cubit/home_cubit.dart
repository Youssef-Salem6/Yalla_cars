import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/services/location_service.dart';
import '../../data/models/active_car_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final LocationService? locationService;

  HomeCubit({this.locationService}) : super(const HomeInitial());

  LocationService? get _resolvedLocationService {
    if (locationService != null) return locationService;
    if (sl.isRegistered<LocationService>()) {
      return sl<LocationService>();
    }
    return null;
  }

  Future<void> loadHomeDashboard({bool autoFetchGps = true}) async {
    emit(const HomeLoading());
    try {
      final locService = _resolvedLocationService;
      final initialLocation = locService?.getCachedAddress() ?? 'القاهرة، المعادي';
      final cachedLat = locService?.getCachedLatitude();
      final cachedLng = locService?.getCachedLongitude();

      // Emit loaded state immediately with cached data for instant UI render
      emit(
        HomeLoaded(
          car: ActiveCarModel.sampleHyundai(),
          availableCars: [
            ActiveCarModel.sampleHyundai(),
            ActiveCarModel.sample(),
          ],
          unreadNotifications: 2,
          userName: 'أحمد',
          currentLocation: initialLocation,
          latitude: cachedLat,
          longitude: cachedLng,
          isLocationLoading: autoFetchGps && locService != null,
        ),
      );

      // Automatically check permissions and fetch live GPS location smoothly in the background
      if (autoFetchGps && locService != null) {
        _fetchLiveGpsLocation(locService);
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<UserLocationResult?> _fetchLiveGpsLocation(LocationService locService) async {
    try {
      final result = await locService.determinePosition(isArabic: true);
      if (!isClosed && state is HomeLoaded) {
        final current = state as HomeLoaded;
        emit(
          current.copyWith(
            currentLocation: result.readableAddress,
            latitude: result.latitude ?? current.latitude,
            longitude: result.longitude ?? current.longitude,
            isGpsLocation: result.isGpsSource,
            isLocationLoading: false,
          ),
        );
      }
      return result;
    } catch (_) {
      if (!isClosed && state is HomeLoaded) {
        emit((state as HomeLoaded).copyWith(isLocationLoading: false));
      }
      return null;
    }
  }

  /// Manually re-checks permissions and refreshes live GPS location
  Future<void> refreshLocation() async {
    final locService = _resolvedLocationService;
    if (locService == null || state is! HomeLoaded) return;

    emit((state as HomeLoaded).copyWith(isLocationLoading: true));
    await _fetchLiveGpsLocation(locService);
  }

  void updateManualLocation(String location) {
    final currentState = state;
    if (currentState is! HomeLoaded) return;

    final cleanLocation = location.replaceAll('📍', '').trim();
    emit(
      currentState.copyWith(
        currentLocation: cleanLocation,
        isGpsLocation: false,
      ),
    );

    _resolvedLocationService?.saveLocation(cleanLocation);
  }

  void updateOdometer(int newOdometer) {
    final currentState = state;
    if (currentState is! HomeLoaded) return;

    final currentCar = currentState.car;
    const totalInterval = 10000; // typical 10,000 km oil cycle
    final remaining = currentCar.nextOilOdometer - newOdometer;
    final double newHealth = remaining <= 0
        ? 0.0
        : (remaining / totalInterval).clamp(0.0, 1.0);

    final updatedCar = currentCar.copyWith(
      currentOdometer: newOdometer,
      oilHealthPercent: double.parse(newHealth.toStringAsFixed(2)),
    );

    emit(currentState.copyWith(car: updatedCar));
  }

  void selectCar(ActiveCarModel car) {
    final currentState = state;
    if (currentState is! HomeLoaded) return;
    emit(currentState.copyWith(car: car));
  }

  void addCar(ActiveCarModel newCar) {
    final currentState = state;
    if (currentState is! HomeLoaded) return;
    final updatedList = List<ActiveCarModel>.from(currentState.availableCars)
      ..add(newCar);
    emit(currentState.copyWith(
      car: newCar,
      availableCars: updatedList,
    ));
  }
}
