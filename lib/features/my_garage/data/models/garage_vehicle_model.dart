import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/garage_vehicle_entity.dart';

part 'garage_vehicle_model.g.dart';

@JsonSerializable()
class MaintenanceReminderModel {
  final String id;
  final String title;
  @JsonKey(name: 'due_date')
  final DateTime dueDate;
  @JsonKey(name: 'due_mileage_km')
  final int? dueMileageKm;
  @JsonKey(name: 'is_overdue')
  final bool isOverdue;

  const MaintenanceReminderModel({
    required this.id,
    required this.title,
    required this.dueDate,
    this.dueMileageKm,
    this.isOverdue = false,
  });

  factory MaintenanceReminderModel.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceReminderModelFromJson(json);

  Map<String, dynamic> toJson() => _$MaintenanceReminderModelToJson(this);

  MaintenanceReminderEntity toEntity() => MaintenanceReminderEntity(
        id: id,
        title: title,
        dueDate: dueDate,
        dueMileageKm: dueMileageKm,
        isOverdue: isOverdue,
      );
}

@JsonSerializable()
class GarageVehicleModel {
  final String id;
  final String brand;
  final String model;
  final int year;
  @JsonKey(name: 'plate_number')
  final String plateNumber;
  final String? vin;
  @JsonKey(name: 'mileage_km')
  final int mileageKm;
  @JsonKey(name: 'health_score')
  final int healthScore;
  final List<MaintenanceReminderModel> reminders;

  const GarageVehicleModel({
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

  factory GarageVehicleModel.fromJson(Map<String, dynamic> json) =>
      _$GarageVehicleModelFromJson(json);

  Map<String, dynamic> toJson() => _$GarageVehicleModelToJson(this);

  GarageVehicleEntity toEntity() => GarageVehicleEntity(
        id: id,
        brand: brand,
        model: model,
        year: year,
        plateNumber: plateNumber,
        vin: vin,
        mileageKm: mileageKm,
        healthScore: healthScore,
        reminders: reminders.map((e) => e.toEntity()).toList(),
      );
}

