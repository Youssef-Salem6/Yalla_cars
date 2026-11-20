import 'package:equatable/equatable.dart';

/// Entity representing a published car model available in the showroom.
class CarModelEntity extends Equatable {
  final String id;
  final String slug;
  final String name;
  final String nameEn;
  final String brandSlug;
  final String brandName;
  final String bodyStyle;
  final String bodyStyleEn;
  final String segment;
  final String cover;
  final int year;
  final String transmission;
  final double price;
  final String formattedPrice;
  final bool isAvailable;
  final bool isInspected;
  final Map<String, dynamic>? specs;

  const CarModelEntity({
    required this.id,
    required this.slug,
    required this.name,
    required this.nameEn,
    required this.brandSlug,
    required this.brandName,
    required this.bodyStyle,
    required this.bodyStyleEn,
    required this.segment,
    required this.cover,
    required this.year,
    required this.transmission,
    required this.price,
    required this.formattedPrice,
    this.isAvailable = true,
    this.isInspected = true,
    this.specs,
  });

  @override
  List<Object?> get props => [
    id,
    slug,
    name,
    nameEn,
    brandSlug,
    brandName,
    bodyStyle,
    bodyStyleEn,
    segment,
    cover,
    year,
    transmission,
    price,
    formattedPrice,
    isAvailable,
    isInspected,
  ];
}
