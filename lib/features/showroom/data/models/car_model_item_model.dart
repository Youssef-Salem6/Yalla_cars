import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/car_model_entity.dart';
import 'body_style_model.dart';
import 'brand_model.dart';

part 'car_model_item_model.g.dart';

@JsonSerializable()
class CarModelItemModel extends CarModelEntity {
  const CarModelItemModel({
    required super.id,
    required super.slug,
    required super.name,
    required super.nameEn,
    required super.brandSlug,
    required super.brandName,
    required super.bodyStyle,
    required super.bodyStyleEn,
    required super.segment,
    required super.cover,
    required super.year,
    required super.transmission,
    required super.price,
    required super.formattedPrice,
    super.isAvailable,
    super.isInspected,
    super.specs,
  });

  factory CarModelItemModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$CarModelItemModelToJson(this);

  factory CarModelItemModel.fromEntity(CarModelEntity entity) {
    return CarModelItemModel(
      id: entity.id,
      slug: entity.slug,
      name: entity.name,
      nameEn: entity.nameEn,
      brandSlug: entity.brandSlug,
      brandName: entity.brandName,
      bodyStyle: entity.bodyStyle,
      bodyStyleEn: entity.bodyStyleEn,
      segment: entity.segment,
      cover: entity.cover,
      year: entity.year,
      transmission: entity.transmission,
      price: entity.price,
      formattedPrice: entity.formattedPrice,
      isAvailable: entity.isAvailable,
      isInspected: entity.isInspected,
      specs: entity.specs,
    );
  }
}
