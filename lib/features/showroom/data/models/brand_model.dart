import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/brand_entity.dart';

part 'brand_model.g.dart';

@JsonSerializable()
class BrandModel extends BrandEntity {
  const BrandModel({
    required super.id,
    required super.slug,
    required super.name,
    required super.nameEn,
    required super.logo,
    required super.countryCode,
    required super.modelCount,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);

  Map<String, dynamic> toJson() => _$BrandModelToJson(this);

  factory BrandModel.fromEntity(BrandEntity entity) {
    return BrandModel(
      id: entity.id,
      slug: entity.slug,
      name: entity.name,
      nameEn: entity.nameEn,
      logo: entity.logo,
      countryCode: entity.countryCode,
      modelCount: entity.modelCount,
    );
  }
}
