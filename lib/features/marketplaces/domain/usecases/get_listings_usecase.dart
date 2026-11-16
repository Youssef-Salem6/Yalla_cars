import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/marketplace_listing_entity.dart';
import '../repositories/marketplaces_repository.dart';

class GetMarketplaceListingsUseCase {
  final MarketplacesRepository _repository;

  const GetMarketplaceListingsUseCase(this._repository);

  Future<Either<Failure, List<MarketplaceListingEntity>>> call({
    required MarketplaceCategory category,
    String? query,
  }) {
    return _repository.getListings(category: category, query: query);
  }
}

