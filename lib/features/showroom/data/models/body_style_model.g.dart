part of 'body_style_model.dart';

BodyStyleModel _$BodyStyleModelFromJson(Map<String, dynamic> json) =>
    BodyStyleModel(
      id: json['id'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      nameEn: json['nameEn'] as String? ?? json['name_en'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );

Map<String, dynamic> _$BodyStyleModelToJson(BodyStyleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'nameEn': instance.nameEn,
      'image': instance.image,
    };
