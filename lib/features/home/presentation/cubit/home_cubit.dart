import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/active_car_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeInitial());

  Future<void> loadHomeDashboard() async {
    emit(const HomeLoading());
    try {
      // Simulate fast network fetch / local cache retrieval
      await Future<void>.delayed(const Duration(milliseconds: 350));
      emit(
        HomeLoaded(
          car: ActiveCarModel.sample(),
          unreadNotifications: 2,
          userName: 'أحمد',
          currentLocation: 'القاهرة، المعادي',
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void updateOdometer(int newOdometer) {
    final currentState = state;
    if (currentState is! HomeLoaded) return;

    final currentCar = currentState.car;
    // Calculate new oil health percent based on remaining distance
    final totalInterval = 10000; // typical 10,000 km oil cycle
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

