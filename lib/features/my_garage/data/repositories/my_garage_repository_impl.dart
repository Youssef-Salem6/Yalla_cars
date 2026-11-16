import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/garage_vehicle_entity.dart';
import '../../domain/repositories/my_garage_repository.dart';
import '../datasources/my_garage_remote_datasource.dart';

class MyGarageRepositoryImpl implements MyGarageRepository {
  final MyGarageRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const MyGarageRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<GarageVehicleEntity>>> getGarageVehicles() async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getGarageVehicles();
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, String>> diagnoseWithAiDoctor({
    required String vehicleId,
    required String symptoms,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final diagnosis = await _remoteDataSource.diagnoseWithAiDoctor(
        vehicleId: vehicleId,
        symptoms: symptoms,
      );
      return Right(diagnosis);
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
