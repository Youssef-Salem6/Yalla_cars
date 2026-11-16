import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/car_spec_entity.dart';

part 'car_spec_model.g.dart';

@JsonSerializable()
class CarSpecModel {
  final String id;
  final String brand;
  final String model;
  final int year;
  @JsonKey(name: 'official_price_egp')
  final double officialPriceEgp;
  final int horsepower;
  @JsonKey(name: 'torque_nm')
  final int torqueNm;
  @JsonKey(name: 'fuel_type')
  final String fuelType;
  final String transmission;
  @JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;
  @JsonKey(name: 'model_3d_url')
  final String? model3dUrl;
  @JsonKey(name: 'deep_specs')
  final Map<String, String> deepSpecs;

  const CarSpecModel({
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

  factory CarSpecModel.fromJson(Map<String, dynamic> json) =>
      _$CarSpecModelFromJson(json);

  Map<String, dynamic> toJson() => _$CarSpecModelToJson(this);

  CarSpecEntity toEntity() => CarSpecEntity(
        id: id,
        brand: brand,
        model: model,
        year: year,
        officialPriceEgp: officialPriceEgp,
        horsepower: horsepower,
        torqueNm: torqueNm,
        fuelType: fuelType,
        transmission: transmission,
        thumbnailUrl: thumbnailUrl,
        model3dUrl: model3dUrl,
        deepSpecs: deepSpecs,
      );
}

