// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceLocationModel _$ServiceLocationModelFromJson(
  Map<String, dynamic> json,
) => ServiceLocationModel(
  id: json['id'] as String,
  name: json['name'] as String,
  category: json['category'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  address: json['address'] as String,
  rating: (json['rating'] as num).toDouble(),
  isOpenNow: json['is_open_now'] as bool,
  phone: json['phone'] as String,
);

Map<String, dynamic> _$ServiceLocationModelToJson(
  ServiceLocationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'address': instance.address,
  'rating': instance.rating,
  'is_open_now': instance.isOpenNow,
  'phone': instance.phone,
};
