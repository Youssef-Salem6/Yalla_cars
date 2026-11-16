// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketplace_listing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketplaceListingModel _$MarketplaceListingModelFromJson(
  Map<String, dynamic> json,
) => MarketplaceListingModel(
  id: json['id'] as String,
  category: json['category'] as String,
  title: json['title'] as String,
  priceEgp: (json['price_egp'] as num).toDouble(),
  city: json['city'] as String,
  sellerName: json['seller_name'] as String,
  thumbnailUrl: json['thumbnail_url'] as String?,
  isVerified: json['is_verified'] as bool? ?? false,
);

Map<String, dynamic> _$MarketplaceListingModelToJson(
  MarketplaceListingModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'title': instance.title,
  'price_egp': instance.priceEgp,
  'city': instance.city,
  'seller_name': instance.sellerName,
  'thumbnail_url': instance.thumbnailUrl,
  'is_verified': instance.isVerified,
};
