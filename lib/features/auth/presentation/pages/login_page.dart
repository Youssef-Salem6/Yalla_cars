import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/otp_pin_field.dart';

enum AuthScreenStep { phoneInput, otpVerification, emailLogin }

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneFormKey = GlobalKey<FormState>();
  final _emailFormKey = GlobalKey<FormState>();

  AuthScreenStep _currentStep = AuthScreenStep.phoneInput;

  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Timer? _resendTimer;
  int _secondsRemaining = 60;
  bool _canResend = false;
  String _activeNormalizedPhone = '';

  @override
  void dispose() {
    _resendTimer?.cancel();
    _phoneController.dispose();
    _otpController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() {
      _secondsRemaining = 60;
      _canResend = false;
    });
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 1) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
        setState(() => _canResend = true);
      }
    });
  }

  void _onSendOtp() {
    if (!(_phoneFormKey.currentState?.validate() ?? false)) return;
    final phone = _phoneController.text.trim();
    _activeNormalizedPhone = Validators.normalizeEgyptianPhone(phone);
    context.read<AuthCubit>().requestOtp(phone);
  }

  void _onVerifyOtp() {
    final otp = _otpController.text.trim();
    if (otp.length < 6) {
      context.showAppSnackBar(AppStrings.invalidOtp.tr(), isError: true);
      return;
    }
    context.read<AuthCubit>().verifyOtp(
          phone: _activeNormalizedPhone.isNotEmpty
              ? _activeNormalizedPhone
              : _phoneController.text.trim(),
          otpCode: otp,
        );
  }

  void _onResendOtp() {
    if (!_canResend) return;
    _otpController.clear();
    context.read<AuthCubit>().requestOtp(_phoneController.text.trim());
    _startResendTimer();
  }

  void _onEmailSubmit() {
    if (!(_emailFormKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().loginWithEmail(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: _currentStep != AuthScreenStep.phoneInput
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded),
                onPressed: () {
                  setState(() {
                    _currentStep = AuthScreenStep.phoneInput;
                  });
                },
              )
            : (context.canPop()
                ? IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => context.pop(),
                  )
                : null),
        actions: [
          TextButton.icon(
            onPressed: () {
              final newLocale = context.locale.languageCode == 'ar'
                  ? const Locale('en')
                  : const Locale('ar');
              context.setLocale(newLocale);
            },
            icon: const Icon(Icons.language_rounded, size: 18),
            label: Text(
              context.locale.languageCode == 'ar' ? 'English' : 'عربي',
              style: AppTextStyles.labelMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            context.showAppSnackBar(state.message, isError: true);
          } else if (state is AuthOtpSent) {
            setState(() {
              _currentStep = AuthScreenStep.otpVerification;
              _activeNormalizedPhone = state.phone;
            });
            _startResendTimer();
            context.showAppSnackBar(
              '${AppStrings.otpTitle.tr()}: ${state.phone}',
            );
          } else if (state is AuthAuthenticated) {
            context.showAppSnackBar(
              '${AppStrings.welcomeBack.tr()}: ${state.user.fullName}',
            );
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(RouteNames.home);
            }
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 8.h),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.04, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: _buildCurrentStepView(isDark, isLoading),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCurrentStepView(bool isDark, bool isLoading) {
    switch (_currentStep) {
      case AuthScreenStep.phoneInput:
        return _buildPhoneInputStep(isDark, isLoading);
      case AuthScreenStep.otpVerification:
        return _buildOtpVerificationStep(isDark, isLoading);
      case AuthScreenStep.emailLogin:
        return _buildEmailLoginStep(isDark, isLoading);
    }
  }

  // ==========================================================
  // STEP 1: Phone Number Input
  // ==========================================================
  Widget _buildPhoneInputStep(bool isDark, bool isLoading) {
    return Form(
      key: _phoneFormKey,
      child: Column(
        key: const ValueKey('phone_step'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 12.h),

          // Luxury Brand Card
          _buildHeroHeader(
            isDark: isDark,
            title: AppStrings.enterPhoneTitle.tr(),
            subtitle: AppStrings.enterPhoneDesc.tr(),
          ),

          SizedBox(height: 28.h),

          // Phone Number Input with Flag
          Text(
            AppStrings.phoneLabel.tr(),
            style: AppTextStyles.titleMedium.copyWith(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10.h),

          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.surfaceGrey,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
                width: 1.2,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Row(
              children: [
                // Egyptian Flag + Code Badge
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: AppColors.accentGold.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      Text('🇪🇬', style: TextStyle(fontSize: 18.sp)),
                      SizedBox(width: 6.w),
                      Text(
                        '+20',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: isDark
                              ? AppColors.accentGold
                              : const Color(0xFF996B00),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Container(
                  width: 1.2,
                  height: 28.h,
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
                SizedBox(width: 12.w),

                // Text Input
                Expanded(
                  child: TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                    decoration: InputDecoration(
                      hintText: '010 1234 5678',
                      hintStyle: AppTextStyles.bodyMedium.copyWith(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    validator: Validators.validateEgyptianPhone,
                    onFieldSubmitted: (_) => _onSendOtp(),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 14.h),

          // Auto-login / Registration helper note
          Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 16.sp,
                color: AppColors.successGreen,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  AppStrings.autoLoginHint.tr(),
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 28.h),

          // CTA: Send OTP Code Button
          CustomButton(
            label: AppStrings.sendOtpBtn.tr(),
            isLoading: isLoading,
            onPressed: _onSendOtp,
            variant: CustomButtonVariant.primaryGold,
            icon: Icons.sms_outlined,
          ),

          SizedBox(height: 28.h),

          // Divider
          _buildDivider(isDark, AppStrings.orLoginWith.tr()),

          SizedBox(height: 18.h),

          // Social Login Buttons (Google & Microsoft)
          _buildSocialRow(context, isLoading, isDark),

          SizedBox(height: 18.h),

          // Switch to Email Login
          Center(
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _currentStep = AuthScreenStep.emailLogin;
                });
              },
              icon: Icon(
                Icons.mail_outline_rounded,
                size: 18.sp,
                color: AppColors.accentGold,
              ),
              label: Text(
                AppStrings.switchToEmail.tr(),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(height: 24.h),

          // Terms notice
          Text(
            AppStrings.termsNotice.tr(),
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  // ==========================================================
  // STEP 2: OTP Verification
  // ==========================================================
  Widget _buildOtpVerificationStep(bool isDark, bool isLoading) {
    return Column(
      key: const ValueKey('otp_step'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 10.h),

        // Phone Badge Card with Edit Button
        Container(
          padding: EdgeInsets.all(18.w),
          decoration: BoxDecoration(
            color: AppColors.primaryNavy,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryNavy.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentGold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      AppStrings.otpVerificationTitle.tr(),
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.accentGold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _currentStep = AuthScreenStep.phoneInput;
                      });
                    },
                    borderRadius: BorderRadius.circular(8.r),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 4.h,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 15.sp,
                            color: AppColors.accentGold,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            AppStrings.editNumber.tr(),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.accentGold,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                AppStrings.otpSentTo.tr(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.backgroundWhite.withValues(alpha: 0.8),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                _activeNormalizedPhone.isNotEmpty
                    ? _activeNormalizedPhone
                    : _phoneController.text,
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 32.h),

        // 6-Digit Pin Input
        OtpPinField(
          length: 6,
          controller: _otpController,
          onCompleted: (_) => _onVerifyOtp(),
        ),

        SizedBox(height: 24.h),

        // Resend Timer Row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!_canResend) ...[
              Icon(
                Icons.timer_outlined,
                size: 16.sp,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              SizedBox(width: 6.w),
              Text(
                '${AppStrings.resendCodeIn.tr()} 00:${_secondsRemaining.toString().padLeft(2, '0')} ${AppStrings.sec.tr()}',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ] else ...[
              Text(
                AppStrings.didntReceiveCode.tr(),
                style: AppTextStyles.bodyMedium,
              ),
              SizedBox(width: 6.w),
              GestureDetector(
                onTap: _onResendOtp,
                child: Text(
                  AppStrings.resendCode.tr(),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.accentGold,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.accentGold,
                  ),
                ),
              ),
            ],
          ],
        ),

        SizedBox(height: 32.h),

        // Verify CTA Button
        CustomButton(
          label: AppStrings.verifyAndContinue.tr(),
          isLoading: isLoading,
          onPressed: _onVerifyOtp,
          variant: CustomButtonVariant.primaryGold,
          icon: Icons.check_circle_outline_rounded,
        ),

        SizedBox(height: 20.h),
      ],
    );
  }

  // ==========================================================
  // STEP 3: Optional Email / Password Login
  // ==========================================================
  Widget _buildEmailLoginStep(bool isDark, bool isLoading) {
    return Form(
      key: _emailFormKey,
      child: Column(
        key: const ValueKey('email_step'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 12.h),
          _buildHeroHeader(
            isDark: isDark,
            title: AppStrings.login.tr(),
            subtitle: AppStrings.loginSubtitle.tr(),
          ),
          SizedBox(height: 24.h),
          CustomTextField(
            controller: _emailController,
            label: AppStrings.emailLabel.tr(),
            hint: AppStrings.emailHint.tr(),
            keyboardType: TextInputType.emailAddress,
            prefixIcon: const Icon(Icons.mail_outline_rounded),
            validator: Validators.validateEmail,
          ),
          SizedBox(height: 16.h),
          CustomTextField(
            controller: _passwordController,
            label: AppStrings.passwordLabel.tr(),
            hint: AppStrings.passwordHint.tr(),
            obscureText: true,
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            validator: Validators.validatePassword,
          ),
          SizedBox(height: 24.h),
          CustomButton(
            label: AppStrings.login.tr(),
            isLoading: isLoading,
            onPressed: _onEmailSubmit,
            variant: CustomButtonVariant.primaryGold,
          ),
          SizedBox(height: 20.h),
          Center(
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _currentStep = AuthScreenStep.phoneInput;
                });
              },
              icon: Icon(
                Icons.phone_android_rounded,
                size: 18.sp,
                color: AppColors.accentGold,
              ),
              label: Text(
                AppStrings.switchToPhone.tr(),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // Shared Components
  // ==========================================================
  Widget _buildHeroHeader({
    required bool isDark,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNavy.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52.w,
            height: 52.w,
            decoration: BoxDecoration(
              color: AppColors.accentGold.withValues(alpha: 0.18),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accentGold, width: 1.5),
            ),
            child: Icon(
              Icons.directions_car_filled_rounded,
              color: AppColors.accentGold,
              size: 28.sp,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      AppStrings.appName.tr(),
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.accentGold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        'مصر',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primaryNavy,
                          fontWeight: FontWeight.bold,
                          fontSize: 10.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.backgroundWhite.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark, String text) {
    final dividerColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    return Row(
      children: [
        Expanded(child: Divider(color: dividerColor, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Text(
            text,
            style: AppTextStyles.bodySmall.copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(child: Divider(color: dividerColor, thickness: 1)),
      ],
    );
  }

  Widget _buildSocialRow(
    BuildContext context,
    bool isLoading,
    bool isDark,
  ) {
    return Row(
      children: [
        // Google Button
        Expanded(
          child: _SocialCard(
            label: 'Google',
            iconAsset: AppAssets.iconGoogle,
            backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
            textColor:
                isDark ? AppColors.textPrimaryDark : const Color(0xFF1F1F1F),
            borderColor: isDark ? AppColors.borderDark : const Color(0xFFE2E8F0),
            isDisabled: isLoading,
            onTap: () => context.read<AuthCubit>().signInWithGoogle(),
          ),
        ),
        SizedBox(width: 12.w),

        // Microsoft Button
        Expanded(
          child: _SocialCard(
            label: 'Microsoft',
            iconAsset: AppAssets.iconMicrosoft,
            backgroundColor:
                isDark ? const Color(0xFF1E293B) : const Color(0xFF0F172A),
            textColor: Colors.white,
            borderColor: isDark ? AppColors.borderDark : Colors.transparent,
            isDisabled: isLoading,
            onTap: () => context.read<AuthCubit>().signInWithMicrosoft(),
          ),
        ),
      ],
    );
  }
}

class _SocialCard extends StatelessWidget {
  final String label;
  final String iconAsset;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  final bool isDisabled;
  final VoidCallback onTap;

  const _SocialCard({
    required this.label,
    required this.iconAsset,
    required this.backgroundColor,
    required this.textColor,
    required this.borderColor,
    required this.isDisabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: isDisabled ? null : onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: borderColor, width: 1.2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(iconAsset, width: 20.w, height: 20.w),
                SizedBox(width: 8.w),
                Text(
                  label,
                  style: AppTextStyles.labelLarge.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
