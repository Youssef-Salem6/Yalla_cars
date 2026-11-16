import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/marketplace_listing_entity.dart';
import '../models/marketplace_listing_model.dart';

abstract class MarketplacesRemoteDataSource {
  Future<List<MarketplaceListingModel>> getListings({
    required MarketplaceCategory category,
    String? query,
  });
}

class MarketplacesRemoteDataSourceImpl implements MarketplacesRemoteDataSource {
  final DioClient _dioClient;

  const MarketplacesRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<MarketplaceListingModel>> getListings({
    required MarketplaceCategory category,
    String? query,
  }) async {
    final endpoint = switch (category) {
      MarketplaceCategory.buySellCars => ApiEndpoints.marketplaceCars,
      MarketplaceCategory.spareParts => ApiEndpoints.marketplaceSpareParts,
      MarketplaceCategory.rental => ApiEndpoints.marketplaceRental,
      MarketplaceCategory.instructors => ApiEndpoints.marketplaceInstructors,
    };

    final response = await _dioClient.get(
      endpoint,
      queryParameters: {'q': ?query},
    );
    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(MarketplaceListingModel.fromJson).toList();
  }
}
