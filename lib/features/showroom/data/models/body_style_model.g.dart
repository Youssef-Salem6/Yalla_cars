part of 'body_style_model.dart';

BodyStyleModel _$BodyStyleModelFromJson(Map<String, dynamic> json) {
  final slug = (json['slug'] ?? '').toString().toLowerCase();
  final rawName = (json['name'] ?? '').toString();
  final rawNameEn = (json['nameEn'] ??
          json['name_en'] ??
          BodyStyleModel.englishNamesBySlug[slug] ??
          rawName)
      .toString();

  final mappedArabic = BodyStyleModel.arabicNamesBySlug[slug];
  final arabicName =
      (json['nameAr'] ?? json['name_ar'] ?? mappedArabic ?? rawName)
          .toString();

  final countRaw = json['modelCount'] ?? json['model_count'];
  final int count;
  if (countRaw is num) {
    count = countRaw.toInt();
  } else if (countRaw is String) {
    count = int.tryParse(countRaw) ?? 0;
  } else {
    count = 0;
  }

  return BodyStyleModel(
    id: (json['id'] ?? '').toString(),
    slug: slug.isNotEmpty ? slug : (json['id'] ?? '').toString(),
    name: arabicName.isNotEmpty ? arabicName : rawName,
    nameEn: rawNameEn.isNotEmpty ? rawNameEn : rawName,
    image: (json['image'] ?? '').toString(),
    modelCount: count,
  );
}

Map<String, dynamic> _$BodyStyleModelToJson(BodyStyleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'nameEn': instance.nameEn,
      'image': instance.image,
      'modelCount': instance.modelCount,
    };
