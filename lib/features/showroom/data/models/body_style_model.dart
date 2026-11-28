import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/body_style_entity.dart';

part 'body_style_model.g.dart';

@JsonSerializable()
class BodyStyleModel extends BodyStyleEntity {
  const BodyStyleModel({
    required super.id,
    required super.slug,
    required super.name,
    required super.nameEn,
    required super.image,
    super.modelCount = 0,
  });

  static const Map<String, String> arabicNamesBySlug = {
    'convertible': 'كابريوليه',
    'coupe': 'كوبيه',
    'crossover': 'كروس أوفر',
    'evs': 'كهربائية',
    'hatchback': 'هاتشباك',
    'hybrids': 'هايبرد',
    'luxury': 'فاخرة',
    'pickup': 'بيك أب',
    'sedan': 'سيدان',
    'small-cars': 'سيارات صغيرة',
    'sports-cars': 'سيارات رياضية',
    'suv': 'دفع رباعي',
    'van': 'فان عائلي',
    'wagon': 'ستيشن واجن',
  };

  static const Map<String, String> englishNamesBySlug = {
    'convertible': 'Convertibles',
    'coupe': 'Coupes',
    'crossover': 'Crossovers',
    'evs': 'EVs',
    'hatchback': 'Hatchbacks',
    'hybrids': 'Hybrids',
    'luxury': 'Luxury',
    'pickup': 'Pickup Trucks',
    'sedan': 'Sedans',
    'small-cars': 'Small Cars',
    'sports-cars': 'Sports Cars',
    'suv': 'SUVs',
    'van': 'Minivans & Vans',
    'wagon': 'Station Wagons',
  };

  factory BodyStyleModel.fromJson(Map<String, dynamic> json) =>
      _$BodyStyleModelFromJson(json);

  Map<String, dynamic> toJson() => _$BodyStyleModelToJson(this);

  factory BodyStyleModel.fromEntity(BodyStyleEntity entity) {
    return BodyStyleModel(
      id: entity.id,
      slug: entity.slug,
      name: entity.name,
      nameEn: entity.nameEn,
      image: entity.image,
      modelCount: entity.modelCount,
    );
  }
}
