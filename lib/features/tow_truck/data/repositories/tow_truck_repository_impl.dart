import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/tow_request_entity.dart';
import '../../domain/repositories/tow_truck_repository.dart';
import '../datasources/tow_truck_remote_datasource.dart';

class TowTruckRepositoryImpl implements TowTruckRepository {
  final TowTruckRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const TowTruckRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, TowRequestEntity>> createSosRequest({
    required double pickupLat,
    required double pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    String? notes,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final model = await _remoteDataSource.createSosRequest(
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        dropoffLat: dropoffLat,
        dropoffLng: dropoffLng,
        notes: notes,
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, List<TowBidEntity>>> getLiveBids(
    String requestId,
  ) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getLiveBids(requestId);
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
