import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/service_location_entity.dart';

part 'service_location_model.g.dart';

@JsonSerializable()
class ServiceLocationModel {
  final String id;
  final String name;
  final String category;
  final double latitude;
  final double longitude;
  final String address;
  final double rating;
  @JsonKey(name: 'is_open_now')
  final bool isOpenNow;
  final String phone;

  const ServiceLocationModel({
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

  factory ServiceLocationModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceLocationModelToJson(this);

  ServiceLocationEntity toEntity() {
    final parsedCategory = switch (category) {
      'fuel_ev' => ServicePointCategory.fuelEvStation,
      'spare_parts' => ServicePointCategory.spareParts,
      'car_wash' => ServicePointCategory.carWash,
      _ => ServicePointCategory.workshop,
    };

    return ServiceLocationEntity(
      id: id,
      name: name,
      category: parsedCategory,
      latitude: latitude,
      longitude: longitude,
      address: address,
      rating: rating,
      isOpenNow: isOpenNow,
      phone: phone,
    );
  }
}

