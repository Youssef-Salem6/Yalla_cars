import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/user_entity.dart';

/// Contract for authentication and user session management.
abstract class AuthRepository {
  Future<Either<Failure, void>> requestOtp({required String phone});

  Future<Either<Failure, UserEntity>> verifyOtp({
    required String phone,
    required String otpCode,
  });

  Future<Either<Failure, UserEntity>> loginWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> loginWithPhone({
    required String phone,
    required String password,
  });

  Future<Either<Failure, UserEntity>> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> registerWithPhone({
    required String fullName,
    required String phone,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future<Either<Failure, UserEntity>> signInWithMicrosoft();

  Future<Either<Failure, UserEntity>> getCurrentUser();

  Future<Either<Failure, void>> logout();
}

