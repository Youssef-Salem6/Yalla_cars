import 'package:equatable/equatable.dart';

enum ServicePointCategory { workshop, fuelEvStation, spareParts, carWash }

/// Domain entity representing an automotive service provider on the map.
class ServiceLocationEntity extends Equatable {
  final String id;
  final String name;
  final ServicePointCategory category;
  final double latitude;
  final double longitude;
  final String address;
  final double rating;
  final bool isOpenNow;
  final String phone;

  const ServiceLocationEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.rating,
    required this.isOpenNow,
    required this.phone,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        latitude,
        longitude,
        address,
        rating,
        isOpenNow,
        phone,
      ];
}

