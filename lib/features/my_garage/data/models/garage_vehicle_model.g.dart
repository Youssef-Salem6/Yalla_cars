// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garage_vehicle_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MaintenanceReminderModel _$MaintenanceReminderModelFromJson(
  Map<String, dynamic> json,
) => MaintenanceReminderModel(
  id: json['id'] as String,
  title: json['title'] as String,
  dueDate: DateTime.parse(json['due_date'] as String),
  dueMileageKm: (json['due_mileage_km'] as num?)?.toInt(),
  isOverdue: json['is_overdue'] as bool? ?? false,
);

Map<String, dynamic> _$MaintenanceReminderModelToJson(
  MaintenanceReminderModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'due_date': instance.dueDate.toIso8601String(),
  'due_mileage_km': instance.dueMileageKm,
  'is_overdue': instance.isOverdue,
};

GarageVehicleModel _$GarageVehicleModelFromJson(Map<String, dynamic> json) =>
    GarageVehicleModel(
      id: json['id'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      year: (json['year'] as num).toInt(),
      plateNumber: json['plate_number'] as String,
      vin: json['vin'] as String?,
      mileageKm: (json['mileage_km'] as num).toInt(),
      healthScore: (json['health_score'] as num).toInt(),
      reminders:
          (json['reminders'] as List<dynamic>?)
              ?.map(
                (e) => MaintenanceReminderModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$GarageVehicleModelToJson(GarageVehicleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brand': instance.brand,
      'model': instance.model,
      'year': instance.year,
      'plate_number': instance.plateNumber,
      'vin': instance.vin,
      'mileage_km': instance.mileageKm,
      'health_score': instance.healthScore,
      'reminders': instance.reminders,
    };
