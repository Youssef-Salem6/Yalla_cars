part of 'brand_model.dart';

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) => BrandModel(
      id: json['id'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      nameEn: json['nameEn'] as String? ?? json['name_en'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
      countryCode:
          json['countryCode'] as String? ?? json['country_code'] as String? ?? '',
      modelCount:
          (json['modelCount'] ?? json['model_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BrandModelToJson(BrandModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'nameEn': instance.nameEn,
      'logo': instance.logo,
      'countryCode': instance.countryCode,
      'modelCount': instance.modelCount,
    };
