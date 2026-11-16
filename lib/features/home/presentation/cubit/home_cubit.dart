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

  Future<void> loadHomeDashboard({bool autoDetectGpsIfPermitted = true}) async {
    emit(const HomeLoading());
    try {
      final locService = _resolvedLocationService;
      final initialLocation = locService?.getCachedAddress() ?? 'القاهرة، المعادي';
      final cachedLat = locService?.getCachedLatitude();
      final cachedLng = locService?.getCachedLongitude();

      // Fast retrieval
      await Future<void>.delayed(const Duration(milliseconds: 250));

      emit(
        HomeLoaded(
          car: ActiveCarModel.sample(),
          unreadNotifications: 2,
          userName: 'أحمد',
          currentLocation: initialLocation,
          latitude: cachedLat,
          longitude: cachedLng,
        ),
      );

      // If user has already granted location permission, refresh location smoothly in the background
      if (autoDetectGpsIfPermitted && locService != null) {
        final hasPerm = await locService.hasPermission();
        if (hasPerm) {
          _refreshLocationInBackground(locService);
        }
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _refreshLocationInBackground(LocationService locService) async {
    try {
      final result = await locService.determinePosition(isArabic: true);
      if (result.latitude != null && !isClosed && state is HomeLoaded) {
        final current = state as HomeLoaded;
        emit(
          current.copyWith(
            currentLocation: result.readableAddress,
            latitude: result.latitude,
            longitude: result.longitude,
            isGpsLocation: true,
          ),
        );
      }
    } catch (_) {}
  }

  Future<UserLocationResult?> detectGpsLocation({bool isArabic = true}) async {
    final currentState = state;
    if (currentState is! HomeLoaded) return null;

    emit(currentState.copyWith(isLocationLoading: true));

    final locService = _resolvedLocationService;
    if (locService == null) {
      emit(currentState.copyWith(isLocationLoading: false));
      return null;
    }

    try {
      final result = await locService.determinePosition(isArabic: isArabic);
      if (!isClosed) {
        emit(
          currentState.copyWith(
            currentLocation: result.readableAddress,
            latitude: result.latitude,
            longitude: result.longitude,
            isGpsLocation: result.isGpsSource,
            isLocationLoading: false,
          ),
        );
      }
      return result;
    } catch (e) {
      if (!isClosed) {
        emit(currentState.copyWith(isLocationLoading: false));
      }
      return UserLocationResult(
        readableAddress: currentState.currentLocation,
        isGpsSource: false,
        errorMessage: e.toString(),
      );
    }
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
}
