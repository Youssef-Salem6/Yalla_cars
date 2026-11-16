import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;
  final FlutterSecureStorage _secureStorage;

  const AuthRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
    required this._secureStorage,
  });

  @override
  Future<Either<Failure, void>> requestOtp({required String phone}) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      await _remoteDataSource.requestOtp(phone: phone);
      return const Right(null);
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> verifyOtp({
    required String phone,
    required String otpCode,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final model = await _remoteDataSource.verifyOtp(
        phone: phone,
        otpCode: otpCode,
      );
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final model = await _remoteDataSource.loginWithEmail(
        email: email,
        password: password,
      );
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> loginWithPhone({
    required String phone,
    required String password,
  }) async {
    try {
      final model = await _remoteDataSource.loginWithPhone(
        phone: phone,
        password: password,
      );
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final model = await _remoteDataSource.registerWithEmail(
        fullName: fullName,
        email: email,
        password: password,
      );
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> registerWithPhone({
    required String fullName,
    required String phone,
    required String password,
  }) async {
    try {
      final model = await _remoteDataSource.registerWithPhone(
        fullName: fullName,
        phone: phone,
        password: password,
      );
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final model = await _remoteDataSource.signInWithSocial(provider: 'google');
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithMicrosoft() async {
    try {
      final model =
          await _remoteDataSource.signInWithSocial(provider: 'microsoft');
      await _secureStorage.write(
        key: DioClient.accessTokenKey,
        value: 'mock_token_${model.id}',
      );
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final model = await _remoteDataSource.getCurrentUser();
      return Right(model.toEntity());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _secureStorage.delete(key: DioClient.accessTokenKey);
      return const Right(null);
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
