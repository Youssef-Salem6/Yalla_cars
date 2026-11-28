part of 'brand_model.dart';

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) {
  final slug = (json['slug'] ?? '').toString().toLowerCase();
  final rawName = (json['name'] ?? '').toString();
  final rawNameEn =
      (json['nameEn'] ?? json['name_en'] ?? rawName).toString();
  final mappedArabic = BrandModel.arabicNamesBySlug[slug];
  final arabicName =
      (json['nameAr'] ?? json['name_ar'] ?? mappedArabic ?? rawName)
          .toString();

  final modelCountRaw = json['modelCount'] ?? json['model_count'];
  final int count;
  if (modelCountRaw is num) {
    count = modelCountRaw.toInt();
  } else if (modelCountRaw is String) {
    count = int.tryParse(modelCountRaw) ?? 0;
  } else {
    count = 0;
  }

  return BrandModel(
    id: (json['id'] ?? '').toString(),
    slug: slug.isNotEmpty ? slug : (json['id'] ?? '').toString(),
    name: arabicName.isNotEmpty ? arabicName : rawName,
    nameEn: rawNameEn.isNotEmpty ? rawNameEn : rawName,
    logo: (json['logo'] ?? '').toString(),
    countryCode:
        (json['countryCode'] ?? json['country_code'] ?? '').toString(),
    modelCount: count,
  );
}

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
