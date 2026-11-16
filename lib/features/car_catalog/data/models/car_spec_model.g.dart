// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_spec_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarSpecModel _$CarSpecModelFromJson(Map<String, dynamic> json) => CarSpecModel(
  id: json['id'] as String,
  brand: json['brand'] as String,
  model: json['model'] as String,
  year: (json['year'] as num).toInt(),
  officialPriceEgp: (json['official_price_egp'] as num).toDouble(),
  horsepower: (json['horsepower'] as num).toInt(),
  torqueNm: (json['torque_nm'] as num).toInt(),
  fuelType: json['fuel_type'] as String,
  transmission: json['transmission'] as String,
  thumbnailUrl: json['thumbnail_url'] as String,
  model3dUrl: json['model_3d_url'] as String?,
  deepSpecs:
      (json['deep_specs'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const {},
);

Map<String, dynamic> _$CarSpecModelToJson(CarSpecModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brand': instance.brand,
      'model': instance.model,
      'year': instance.year,
      'official_price_egp': instance.officialPriceEgp,
      'horsepower': instance.horsepower,
      'torque_nm': instance.torqueNm,
      'fuel_type': instance.fuelType,
      'transmission': instance.transmission,
      'thumbnail_url': instance.thumbnailUrl,
      'model_3d_url': instance.model3dUrl,
      'deep_specs': instance.deepSpecs,
    };
