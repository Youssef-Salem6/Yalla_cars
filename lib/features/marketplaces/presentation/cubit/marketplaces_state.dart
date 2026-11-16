import 'package:equatable/equatable.dart';
import '../../domain/entities/marketplace_listing_entity.dart';

abstract class MarketplacesState extends Equatable {
  const MarketplacesState();

  @override
  List<Object?> get props => [];
}

class MarketplacesInitial extends MarketplacesState {
  const MarketplacesInitial();
}

class MarketplacesLoading extends MarketplacesState {
  const MarketplacesLoading();
}

class MarketplacesLoaded extends MarketplacesState {
  final MarketplaceCategory category;
  final List<MarketplaceListingEntity> listings;

  const MarketplacesLoaded({
    required this.category,
    required this.listings,
  });

  @override
  List<Object?> get props => [category, listings];
}

class MarketplacesError extends MarketplacesState {
  final String message;

  const MarketplacesError(this.message);

  @override
  List<Object?> get props => [message];
}

