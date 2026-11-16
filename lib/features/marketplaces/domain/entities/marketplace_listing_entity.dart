import 'package:equatable/equatable.dart';

enum MarketplaceCategory { buySellCars, spareParts, rental, instructors }

/// Domain entity representing an item or service across YallaCars Marketplaces.
class MarketplaceListingEntity extends Equatable {
  final String id;
  final MarketplaceCategory category;
  final String title;
  final double priceEgp;
  final String city;
  final String sellerName;
  final String? thumbnailUrl;
  final bool isVerified;

  const MarketplaceListingEntity({
    required this.id,
    required this.category,
    required this.title,
    required this.priceEgp,
    required this.city,
    required this.sellerName,
    this.thumbnailUrl,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [
        id,
        category,
        title,
        priceEgp,
        city,
        sellerName,
        thumbnailUrl,
        isVerified,
      ];
}

