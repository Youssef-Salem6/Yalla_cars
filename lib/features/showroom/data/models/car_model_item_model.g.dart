part of 'car_model_item_model.dart';

CarModelItemModel _$CarModelItemModelFromJson(Map<String, dynamic> json) =>
    CarModelItemModel(
      id: json['id'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      nameEn: json['nameEn'] as String? ?? json['name_en'] as String? ?? '',
      brandSlug:
          json['brandSlug'] as String? ?? json['brand_slug'] as String? ?? '',
      brandName:
          json['brandName'] as String? ?? json['brand_name'] as String? ?? '',
      bodyStyle:
          json['bodyStyle'] as String? ?? json['body_style'] as String? ?? '',
      bodyStyleEn: json['bodyStyleEn'] as String? ??
          json['body_style_en'] as String? ??
          '',
      segment: json['segment'] as String? ?? '',
      cover: json['cover'] as String? ?? '',
      year: (json['year'] as num?)?.toInt() ?? 2024,
      transmission: json['transmission'] as String? ?? 'أوتوماتيك',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      formattedPrice: json['formattedPrice'] as String? ??
          json['formatted_price'] as String? ??
          '',
      isAvailable:
          json['isAvailable'] as bool? ?? json['is_available'] as bool? ?? true,
      isInspected:
          json['isInspected'] as bool? ?? json['is_inspected'] as bool? ?? true,
      specs: json['specs'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CarModelItemModelToJson(CarModelItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'nameEn': instance.nameEn,
      'brandSlug': instance.brandSlug,
      'brandName': instance.brandName,
      'bodyStyle': instance.bodyStyle,
      'bodyStyleEn': instance.bodyStyleEn,
      'segment': instance.segment,
      'cover': instance.cover,
      'year': instance.year,
      'transmission': instance.transmission,
      'price': instance.price,
      'formattedPrice': instance.formattedPrice,
      'isAvailable': instance.isAvailable,
      'isInspected': instance.isInspected,
      'specs': instance.specs,
    };
