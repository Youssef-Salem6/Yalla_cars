import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final RequestOtpUseCase _requestOtpUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final AuthRepository _authRepository;

  AuthCubit({
    required this._requestOtpUseCase,
    required this._verifyOtpUseCase,
    required this._authRepository,
  }) : super(const AuthInitial());

  Future<void> requestOtp(String phone) async {
    emit(const AuthLoading());
    final normalized = Validators.normalizeEgyptianPhone(phone);
    final result = await _requestOtpUseCase(phone: normalized);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthOtpSent(normalized)),
    );
  }

  Future<void> verifyOtp({
    required String phone,
    required String otpCode,
  }) async {
    emit(const AuthLoading());
    final result = await _verifyOtpUseCase(phone: phone, otpCode: otpCode);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final result = await _authRepository.loginWithEmail(
      email: email.trim(),
      password: password,
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> loginWithPhone({
    required String phone,
    required String password,
  }) async {
    emit(const AuthLoading());
    final normalized = Validators.normalizeEgyptianPhone(phone);
    final result = await _authRepository.loginWithPhone(
      phone: normalized,
      password: password,
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final result = await _authRepository.registerWithEmail(
      fullName: fullName.trim(),
      email: email.trim(),
      password: password,
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> registerWithPhone({
    required String fullName,
    required String phone,
    required String password,
  }) async {
    emit(const AuthLoading());
    final normalized = Validators.normalizeEgyptianPhone(phone);
    final result = await _authRepository.registerWithPhone(
      fullName: fullName.trim(),
      phone: normalized,
      password: password,
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthLoading());
    final result = await _authRepository.signInWithGoogle();
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> signInWithMicrosoft() async {
    emit(const AuthLoading());
    final result = await _authRepository.signInWithMicrosoft();
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> logout() async {
    emit(const AuthLoading());
    final result = await _authRepository.logout();
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }
}
