import 'package:equatable/equatable.dart';

/// Entity representing car manufacturer brand (e.g. Mercedes, BMW, Toyota).
class BrandEntity extends Equatable {
  final String id;
  final String slug;
  final String name;
  final String nameEn;
  final String logo;
  final String countryCode;
  final int modelCount;

  const BrandEntity({
    required this.id,
    required this.slug,
    required this.name,
    required this.nameEn,
    required this.logo,
    required this.countryCode,
    required this.modelCount,
  });

  @override
  List<Object?> get props => [
    id,
    slug,
    name,
    nameEn,
    logo,
    countryCode,
    modelCount,
  ];
}
