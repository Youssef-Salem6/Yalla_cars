import 'package:equatable/equatable.dart';

/// Domain entity representing a vehicle in the YallaCars Egyptian Catalog.
class CarSpecEntity extends Equatable {
  final String id;
  final String brand;
  final String model;
  final int year;
  final double officialPriceEgp;
  final int horsepower;
  final int torqueNm;
  final String fuelType;
  final String transmission;
  final String thumbnailUrl;
  final String? model3dUrl;
  final Map<String, String> deepSpecs;

  const CarSpecEntity({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.officialPriceEgp,
    required this.horsepower,
    required this.torqueNm,
    required this.fuelType,
    required this.transmission,
    required this.thumbnailUrl,
    this.model3dUrl,
    this.deepSpecs = const {},
  });

  @override
  List<Object?> get props => [
        id,
        brand,
        model,
        year,
        officialPriceEgp,
        horsepower,
        torqueNm,
        fuelType,
        transmission,
        thumbnailUrl,
        model3dUrl,
        deepSpecs,
      ];
}

