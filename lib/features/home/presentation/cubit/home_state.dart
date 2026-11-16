import 'package:equatable/equatable.dart';
import '../../data/models/active_car_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final ActiveCarModel car;
  final int unreadNotifications;
  final String userName;
  final String currentLocation;

  const HomeLoaded({
    required this.car,
    this.unreadNotifications = 2,
    this.userName = 'أحمد',
    this.currentLocation = 'القاهرة، المعادي',
  });

  HomeLoaded copyWith({
    ActiveCarModel? car,
    int? unreadNotifications,
    String? userName,
    String? currentLocation,
  }) {
    return HomeLoaded(
      car: car ?? this.car,
      unreadNotifications: unreadNotifications ?? this.unreadNotifications,
      userName: userName ?? this.userName,
      currentLocation: currentLocation ?? this.currentLocation,
    );
  }

  @override
  List<Object?> get props => [
        car,
        unreadNotifications,
        userName,
        currentLocation,
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

