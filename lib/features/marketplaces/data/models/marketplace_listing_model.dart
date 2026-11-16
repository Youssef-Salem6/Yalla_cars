import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/marketplace_listing_entity.dart';

part 'marketplace_listing_model.g.dart';

@JsonSerializable()
class MarketplaceListingModel {
  final String id;
  final String category;
  final String title;
  @JsonKey(name: 'price_egp')
  final double priceEgp;
  final String city;
  @JsonKey(name: 'seller_name')
  final String sellerName;
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;
  @JsonKey(name: 'is_verified')
  final bool isVerified;

  const MarketplaceListingModel({
    required this.id,
    required this.category,
    required this.title,
    required this.priceEgp,
    required this.city,
    required this.sellerName,
    this.thumbnailUrl,
    this.isVerified = false,
  });

  factory MarketplaceListingModel.fromJson(Map<String, dynamic> json) =>
      _$MarketplaceListingModelFromJson(json);

  Map<String, dynamic> toJson() => _$MarketplaceListingModelToJson(this);

  MarketplaceListingEntity toEntity() {
    final parsed = switch (category) {
      'spare_parts' => MarketplaceCategory.spareParts,
      'rental' => MarketplaceCategory.rental,
      'instructors' => MarketplaceCategory.instructors,
      _ => MarketplaceCategory.buySellCars,
    };

    return MarketplaceListingEntity(
      id: id,
      category: parsed,
      title: title,
      priceEgp: priceEgp,
      city: city,
      sellerName: sellerName,
      thumbnailUrl: thumbnailUrl,
      isVerified: isVerified,
    );
  }
}

