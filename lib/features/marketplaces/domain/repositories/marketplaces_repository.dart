import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/marketplace_listing_entity.dart';

abstract class MarketplacesRepository {
  Future<Either<Failure, List<MarketplaceListingEntity>>> getListings({
    required MarketplaceCategory category,
    String? query,
  });
}

