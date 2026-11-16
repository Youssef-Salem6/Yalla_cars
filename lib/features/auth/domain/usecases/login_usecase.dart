import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RequestOtpUseCase {
  final AuthRepository _repository;

  const RequestOtpUseCase(this._repository);

  Future<Either<Failure, void>> call({required String phone}) {
    return _repository.requestOtp(phone: phone);
  }
}

class VerifyOtpUseCase {
  final AuthRepository _repository;

  const VerifyOtpUseCase(this._repository);

  Future<Either<Failure, UserEntity>> call({
    required String phone,
    required String otpCode,
  }) {
    return _repository.verifyOtp(phone: phone, otpCode: otpCode);
  }
}

