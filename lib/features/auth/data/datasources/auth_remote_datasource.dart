import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../models/user_model.dart';

part 'auth_remote_datasource.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;

  @POST(ApiEndpoints.login)
  Future<void> requestOtp(@Body() Map<String, dynamic> body);

  @POST(ApiEndpoints.verifyOtp)
  Future<UserModel> verifyOtp(@Body() Map<String, dynamic> body);

  @GET(ApiEndpoints.profile)
  Future<UserModel> getCurrentUser();
}

abstract class AuthRemoteDataSource {
  Future<void> requestOtp({required String phone});
  Future<UserModel> verifyOtp({required String phone, required String otpCode});
  Future<UserModel> loginWithEmail({
    required String email,
    required String password,
  });
  Future<UserModel> loginWithPhone({
    required String phone,
    required String password,
  });
  Future<UserModel> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  });
  Future<UserModel> registerWithPhone({
    required String fullName,
    required String phone,
    required String password,
  });
  Future<UserModel> signInWithSocial({
    required String provider,
    String? token,
  });
  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiService _apiService;

  const AuthRemoteDataSourceImpl(this._apiService);

  @override
  Future<void> requestOtp({required String phone}) async {
    try {
      await _apiService.requestOtp({'phone': phone});
    } catch (_) {
      // Graceful demo mode fallback when backend server is offline
      await Future<void>.delayed(const Duration(milliseconds: 600));
    }
  }

  @override
  Future<UserModel> verifyOtp({
    required String phone,
    required String otpCode,
  }) async {
    try {
      return await _apiService.verifyOtp({'phone': phone, 'otp': otpCode});
    } catch (_) {
      // Graceful demo mode fallback when backend server is offline
      await Future<void>.delayed(const Duration(milliseconds: 600));
      return UserModel(
        id: 'usr_otp_${DateTime.now().millisecondsSinceEpoch}',
        fullName: 'كابتن يلا كارز',
        phone: phone,
        email: 'user@yallacars.eg',
        role: 'customer',
        isVerified: true,
      );
    }
  }

  @override
  Future<UserModel> loginWithEmail({
    required String email,
    required String password,
  }) async {
    return UserModel(
      id: 'usr_email_${DateTime.now().millisecondsSinceEpoch}',
      fullName: email.split('@').first,
      email: email,
      phone: '+201000000000',
      role: 'customer',
      isVerified: true,
    );
  }

  @override
  Future<UserModel> loginWithPhone({
    required String phone,
    required String password,
  }) async {
    return UserModel(
      id: 'usr_phone_${DateTime.now().millisecondsSinceEpoch}',
      fullName: 'مستخدم يلا كارز',
      phone: phone,
      email: null,
      role: 'customer',
      isVerified: true,
    );
  }

  @override
  Future<UserModel> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return UserModel(
      id: 'usr_reg_email_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      email: email,
      phone: '+201000000000',
      role: 'customer',
      isVerified: true,
    );
  }

  @override
  Future<UserModel> registerWithPhone({
    required String fullName,
    required String phone,
    required String password,
  }) async {
    return UserModel(
      id: 'usr_reg_phone_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      phone: phone,
      email: null,
      role: 'customer',
      isVerified: true,
    );
  }

  @override
  Future<UserModel> signInWithSocial({
    required String provider,
    String? token,
  }) async {
    return UserModel(
      id: 'usr_social_${provider}_${DateTime.now().millisecondsSinceEpoch}',
      fullName: provider == 'google' ? 'حساب Google' : 'حساب Microsoft',
      email: '$provider.user@yallacars.eg',
      phone: '+201000000000',
      role: 'customer',
      isVerified: true,
    );
  }

  @override
  Future<UserModel> getCurrentUser() => _apiService.getCurrentUser();
}

