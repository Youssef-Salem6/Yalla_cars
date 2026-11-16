import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/merchant_branch_entity.dart';
import '../../domain/repositories/business_hub_repository.dart';
import '../datasources/business_hub_remote_datasource.dart';

class BusinessHubRepositoryImpl implements BusinessHubRepository {
  final BusinessHubRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const BusinessHubRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<MerchantBranchEntity>>>
      getMerchantBranches() async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getMerchantBranches();
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
