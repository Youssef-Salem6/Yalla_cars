import 'package:equatable/equatable.dart';

enum TowRequestStatus { searching, bidding, driverAssigned, enRoute, completed, cancelled }

class TowBidEntity extends Equatable {
  final String id;
  final String driverName;
  final double priceEgp;
  final int etaMinutes;
  final double rating;
  final String truckPlate;

  const TowBidEntity({
    required this.id,
    required this.driverName,
    required this.priceEgp,
    required this.etaMinutes,
    required this.rating,
    required this.truckPlate,
  });

  @override
  List<Object?> get props => [id, driverName, priceEgp, etaMinutes, rating, truckPlate];
}

class TowRequestEntity extends Equatable {
  final String id;
  final double pickupLat;
  final double pickupLng;
  final double? dropoffLat;
  final double? dropoffLng;
  final TowRequestStatus status;
  final List<TowBidEntity> bids;

  const TowRequestEntity({
    required this.id,
    required this.pickupLat,
    required this.pickupLng,
    this.dropoffLat,
    this.dropoffLng,
    this.status = TowRequestStatus.searching,
    this.bids = const [],
  });

  @override
  List<Object?> get props => [
        id,
        pickupLat,
        pickupLng,
        dropoffLat,
        dropoffLng,
        status,
        bids,
      ];
}

