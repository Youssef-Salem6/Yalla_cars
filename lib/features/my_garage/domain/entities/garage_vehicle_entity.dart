import 'package:equatable/equatable.dart';

class MaintenanceReminderEntity extends Equatable {
  final String id;
  final String title;
  final DateTime dueDate;
  final int? dueMileageKm;
  final bool isOverdue;

  const MaintenanceReminderEntity({
    required this.id,
    required this.title,
    required this.dueDate,
    this.dueMileageKm,
    this.isOverdue = false,
  });

  @override
  List<Object?> get props => [id, title, dueDate, dueMileageKm, isOverdue];
}

class GarageVehicleEntity extends Equatable {
  final String id;
  final String brand;
  final String model;
  final int year;
  final String plateNumber;
  final String? vin;
  final int mileageKm;
  final int healthScore; // 0..100
  final List<MaintenanceReminderEntity> reminders;

  const GarageVehicleEntity({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.plateNumber,
    this.vin,
    required this.mileageKm,
    required this.healthScore,
    this.reminders = const [],
  });

  @override
  List<Object?> get props => [
        id,
        brand,
        model,
        year,
        plateNumber,
        vin,
        mileageKm,
        healthScore,
        reminders,
      ];
}

