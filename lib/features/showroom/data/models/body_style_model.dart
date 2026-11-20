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
  });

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
    );
  }
}
