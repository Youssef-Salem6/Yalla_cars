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
  final List<ActiveCarModel> availableCars;
  final int unreadNotifications;
  final String userName;
  final String currentLocation;
  final double? latitude;
  final double? longitude;
  final bool isGpsLocation;
  final bool isLocationLoading;

  const HomeLoaded({
    required this.car,
    this.availableCars = const [],
    this.unreadNotifications = 2,
    this.userName = 'أحمد',
    this.currentLocation = 'القاهرة، المعادي',
    this.latitude,
    this.longitude,
    this.isGpsLocation = false,
    this.isLocationLoading = false,
  });

  HomeLoaded copyWith({
    ActiveCarModel? car,
    List<ActiveCarModel>? availableCars,
    int? unreadNotifications,
    String? userName,
    String? currentLocation,
    double? latitude,
    double? longitude,
    bool? isGpsLocation,
    bool? isLocationLoading,
  }) {
    return HomeLoaded(
      car: car ?? this.car,
      availableCars: availableCars ?? this.availableCars,
      unreadNotifications: unreadNotifications ?? this.unreadNotifications,
      userName: userName ?? this.userName,
      currentLocation: currentLocation ?? this.currentLocation,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isGpsLocation: isGpsLocation ?? this.isGpsLocation,
      isLocationLoading: isLocationLoading ?? this.isLocationLoading,
    );
  }

  @override
  List<Object?> get props => [
        car,
        availableCars,
        unreadNotifications,
        userName,
        currentLocation,
        latitude,
        longitude,
        isGpsLocation,
        isLocationLoading,
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

