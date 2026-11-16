import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/tow_request_entity.dart';

part 'tow_request_model.g.dart';

@JsonSerializable()
class TowBidModel {
  final String id;
  @JsonKey(name: 'driver_name')
  final String driverName;
  @JsonKey(name: 'price_egp')
  final double priceEgp;
  @JsonKey(name: 'eta_minutes')
  final int etaMinutes;
  final double rating;
  @JsonKey(name: 'truck_plate')
  final String truckPlate;

  const TowBidModel({
    required this.id,
    required this.driverName,
    required this.priceEgp,
    required this.etaMinutes,
    required this.rating,
    required this.truckPlate,
  });

  factory TowBidModel.fromJson(Map<String, dynamic> json) =>
      _$TowBidModelFromJson(json);

  Map<String, dynamic> toJson() => _$TowBidModelToJson(this);

  TowBidEntity toEntity() => TowBidEntity(
        id: id,
        driverName: driverName,
        priceEgp: priceEgp,
        etaMinutes: etaMinutes,
        rating: rating,
        truckPlate: truckPlate,
      );
}

@JsonSerializable()
class TowRequestModel {
  final String id;
  @JsonKey(name: 'pickup_lat')
  final double pickupLat;
  @JsonKey(name: 'pickup_lng')
  final double pickupLng;
  @JsonKey(name: 'dropoff_lat')
  final double? dropoffLat;
  @JsonKey(name: 'dropoff_lng')
  final double? dropoffLng;
  final String status;
  final List<TowBidModel> bids;

  const TowRequestModel({
    required this.id,
    required this.pickupLat,
    required this.pickupLng,
    this.dropoffLat,
    this.dropoffLng,
    this.status = 'searching',
    this.bids = const [],
  });

  factory TowRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TowRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$TowRequestModelToJson(this);

  TowRequestEntity toEntity() {
    final parsedStatus = switch (status) {
      'bidding' => TowRequestStatus.bidding,
      'driver_assigned' => TowRequestStatus.driverAssigned,
      'en_route' => TowRequestStatus.enRoute,
      'completed' => TowRequestStatus.completed,
      'cancelled' => TowRequestStatus.cancelled,
      _ => TowRequestStatus.searching,
    };

    return TowRequestEntity(
      id: id,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropoffLat: dropoffLat,
      dropoffLng: dropoffLng,
      status: parsedStatus,
      bids: bids.map((e) => e.toEntity()).toList(),
    );
  }
}

