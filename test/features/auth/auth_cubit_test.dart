import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yalla_cars/features/auth/domain/entities/user_entity.dart';
import 'package:yalla_cars/features/auth/domain/repositories/auth_repository.dart';
import 'package:yalla_cars/features/auth/domain/usecases/login_usecase.dart';
import 'package:yalla_cars/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:yalla_cars/features/auth/presentation/cubit/auth_state.dart';

class MockAuthRepository extends Mock implements AuthRepository {}
class MockRequestOtpUseCase extends Mock implements RequestOtpUseCase {}
class MockVerifyOtpUseCase extends Mock implements VerifyOtpUseCase {}

void main() {
  late MockAuthRepository mockRepository;
  late MockRequestOtpUseCase mockRequestOtp;
  late MockVerifyOtpUseCase mockVerifyOtp;
  late AuthCubit authCubit;

  const testUser = UserEntity(
    id: 'user_1',
    fullName: 'أحمد محمود',
    phone: '+201012345678',
    email: 'ahmed@example.com',
  );

  setUp(() {
    mockRepository = MockAuthRepository();
    mockRequestOtp = MockRequestOtpUseCase();
    mockVerifyOtp = MockVerifyOtpUseCase();
    authCubit = AuthCubit(
      requestOtpUseCase: mockRequestOtp,
      verifyOtpUseCase: mockVerifyOtp,
      authRepository: mockRepository,
    );
  });

  tearDown(() {
    authCubit.close();
  });

  group('AuthCubit - Email & Phone Login/Register & Social Auth', () {
    test('loginWithEmail emits AuthLoading then AuthAuthenticated on success',
        () async {
      when(
        () => mockRepository.loginWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(testUser));

      final expectedStates = [
        const AuthLoading(),
        const AuthAuthenticated(testUser),
      ];

      expectLater(authCubit.stream, emitsInOrder(expectedStates));

      await authCubit.loginWithEmail(
        email: 'ahmed@example.com',
        password: 'password123',
      );
    });

    test('loginWithPhone normalizes number and emits AuthAuthenticated on success',
        () async {
      when(
        () => mockRepository.loginWithPhone(
          phone: any(named: 'phone'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(testUser));

      final expectedStates = [
        const AuthLoading(),
        const AuthAuthenticated(testUser),
      ];

      expectLater(authCubit.stream, emitsInOrder(expectedStates));

      await authCubit.loginWithPhone(
        phone: '01012345678',
        password: 'password123',
      );

      verify(
        () => mockRepository.loginWithPhone(
          phone: '+201012345678',
          password: 'password123',
        ),
      ).called(1);
    });

    test('registerWithEmail emits AuthAuthenticated on success', () async {
      when(
        () => mockRepository.registerWithEmail(
          fullName: any(named: 'fullName'),
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(testUser));

      final expectedStates = [
        const AuthLoading(),
        const AuthAuthenticated(testUser),
      ];

      expectLater(authCubit.stream, emitsInOrder(expectedStates));

      await authCubit.registerWithEmail(
        fullName: 'أحمد محمود',
        email: 'ahmed@example.com',
        password: 'password123',
      );
    });

    test('signInWithGoogle emits AuthAuthenticated on success', () async {
      when(() => mockRepository.signInWithGoogle())
          .thenAnswer((_) async => const Right(testUser));

      final expectedStates = [
        const AuthLoading(),
        const AuthAuthenticated(testUser),
      ];

      expectLater(authCubit.stream, emitsInOrder(expectedStates));

      await authCubit.signInWithGoogle();
    });

    test('signInWithMicrosoft emits AuthAuthenticated on success', () async {
      when(() => mockRepository.signInWithMicrosoft())
          .thenAnswer((_) async => const Right(testUser));

      final expectedStates = [
        const AuthLoading(),
        const AuthAuthenticated(testUser),
      ];

      expectLater(authCubit.stream, emitsInOrder(expectedStates));

      await authCubit.signInWithMicrosoft();
    });
  });
}

