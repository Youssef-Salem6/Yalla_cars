import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/marketplace_listing_entity.dart';
import '../../domain/repositories/marketplaces_repository.dart';
import '../datasources/marketplaces_remote_datasource.dart';

class MarketplacesRepositoryImpl implements MarketplacesRepository {
  final MarketplacesRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const MarketplacesRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<MarketplaceListingEntity>>> getListings({
    required MarketplaceCategory category,
    String? query,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getListings(
        category: category,
        query: query,
      );
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
