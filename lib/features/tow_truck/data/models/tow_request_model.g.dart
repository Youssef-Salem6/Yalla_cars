// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tow_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TowBidModel _$TowBidModelFromJson(Map<String, dynamic> json) => TowBidModel(
  id: json['id'] as String,
  driverName: json['driver_name'] as String,
  priceEgp: (json['price_egp'] as num).toDouble(),
  etaMinutes: (json['eta_minutes'] as num).toInt(),
  rating: (json['rating'] as num).toDouble(),
  truckPlate: json['truck_plate'] as String,
);

Map<String, dynamic> _$TowBidModelToJson(TowBidModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'driver_name': instance.driverName,
      'price_egp': instance.priceEgp,
      'eta_minutes': instance.etaMinutes,
      'rating': instance.rating,
      'truck_plate': instance.truckPlate,
    };

TowRequestModel _$TowRequestModelFromJson(Map<String, dynamic> json) =>
    TowRequestModel(
      id: json['id'] as String,
      pickupLat: (json['pickup_lat'] as num).toDouble(),
      pickupLng: (json['pickup_lng'] as num).toDouble(),
      dropoffLat: (json['dropoff_lat'] as num?)?.toDouble(),
      dropoffLng: (json['dropoff_lng'] as num?)?.toDouble(),
      status: json['status'] as String? ?? 'searching',
      bids:
          (json['bids'] as List<dynamic>?)
              ?.map((e) => TowBidModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TowRequestModelToJson(TowRequestModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pickup_lat': instance.pickupLat,
      'pickup_lng': instance.pickupLng,
      'dropoff_lat': instance.dropoffLat,
      'dropoff_lng': instance.dropoffLng,
      'status': instance.status,
      'bids': instance.bids,
    };
