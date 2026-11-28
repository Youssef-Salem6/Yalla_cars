import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/services/notification_audio_service.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/localization_extension.dart';

class HomeTopBar extends StatelessWidget {
  final int unreadNotifications;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onMenuTap;
  final VoidCallback? onProfileTap;

  const HomeTopBar({
    super.key,
    this.unreadNotifications = 2,
    this.onNotificationTap,
    this.onMenuTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. Left: Hamburger Menu Button (Matches Left in Mockup)
          _HamburgerMenuButton(
            isDark: isDark,
            onTap: onMenuTap ??
                () {
                  HapticFeedback.lightImpact();
                  _showAppMenuSheet(context);
                },
          ),

          // 2. Center: YallaCars Brand Logo
          _YallaCarsLogo(isDark: isDark),

          // 3. Right: Language Pill (EN ⌵) + Profile Avatar
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LanguageTogglePill(isDark: isDark),
              SizedBox(width: 8.w),
              _ProfileButton(
                isDark: isDark,
                unreadNotifications: unreadNotifications,
                onTap: onProfileTap ??
                    () {
                      HapticFeedback.lightImpact();
                      context.push(RouteNames.profile);
                    },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAppMenuSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.backgroundWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (ctx) {
        final isArabic = (Localizations.maybeLocaleOf(ctx)?.languageCode ?? 'ar') == 'ar';
        final textColor = isDark ? Colors.white : AppColors.textPrimaryLight;
        final subTextColor = isDark ? Colors.white54 : AppColors.textSecondaryLight;
        final dividerColor = isDark ? Colors.white12 : AppColors.borderLight;

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 20.h),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),

                // Theme Mode Switch (Light / Dark)
                ListTile(
                  leading: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    color: AppColors.accentGold,
                  ),
                  title: Text(
                    isDark ? 'الوضع النهاري (Light Mode)' : 'الوضع الليلي (Dark Mode)',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.goldSoftTint,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: AppColors.accentGold),
                    ),
                    child: Text(
                      isDark ? 'تفعيل النهاري' : 'تفعيل الليلي',
                      style: TextStyle(
                        color: AppColors.goldDark,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    Navigator.pop(ctx);
                    context.read<ThemeCubit>().toggleTheme();
                  },
                ),
                Divider(color: dividerColor, height: 16.h),

                // Language Switch (Arabic / English)
                ListTile(
                  leading: const Icon(Icons.language_rounded, color: AppColors.accentGold),
                  title: Text(
                    isArabic ? 'English' : 'العربية',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.goldSoftTint,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: AppColors.accentGold),
                    ),
                    child: Text(
                      isArabic ? 'Switch to EN' : 'التحويل للعربية',
                      style: TextStyle(
                        color: AppColors.goldDark,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  onTap: () async {
                    HapticFeedback.mediumImpact();
                    Navigator.pop(ctx);
                    final currentLocale = Localizations.maybeLocaleOf(context) ?? const Locale('ar');
                    final nextLocale = currentLocale.languageCode == 'ar'
                        ? const Locale('en')
                        : const Locale('ar');
                    try {
                      await context.setLocale(nextLocale);
                    } catch (_) {}
                    if (sl.isRegistered<DioClient>()) {
                      sl<DioClient>().updateLocale(nextLocale.languageCode);
                    }
                  },
                ),
                Divider(color: dividerColor, height: 16.h),

                // Manage Vehicles
                ListTile(
                  leading: const Icon(Icons.directions_car_rounded, color: AppColors.accentGold),
                  title: Text(
                    'home.manage_vehicles'.trOr('إدارة سياراتي'),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Icon(Icons.chevron_left_rounded, color: subTextColor),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.go(RouteNames.garage);
                  },
                ),

                // Business Hub
                ListTile(
                  leading: const Icon(Icons.business_center_rounded, color: AppColors.accentGold),
                  title: Text(
                    'home.business_hub'.trOr('بوابة الأعمال والشركاء'),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Icon(Icons.chevron_left_rounded, color: subTextColor),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.push(RouteNames.businessHub);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NotificationBell extends StatelessWidget {
  final int unreadCount;
  final bool isDark;
  final VoidCallback onTap;

  const _NotificationBell({
    required this.unreadCount,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: 40.w,
        height: 40.w,
        alignment: Alignment.center,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.notifications_none_rounded,
              color: isDark ? Colors.white : AppColors.primaryNavy,
              size: 26,
            ),
            if (unreadCount > 0)
              Positioned(
                top: 2.h,
                right: 2.w,
                child: Container(
                  padding: EdgeInsets.all(3.r),
                  decoration: const BoxDecoration(
                    color: AppColors.emergencyRed,
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: 16.r,
                    minHeight: 16.r,
                  ),
                  child: Center(
                    child: Text(
                      '$unreadCount',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.bold,
                        height: 1.0,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HamburgerMenuButton extends StatelessWidget {
  final bool isDark;
  final VoidCallback onTap;

  const _HamburgerMenuButton({
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: 40.w,
        height: 40.w,
        alignment: Alignment.center,
        child: Icon(
          Icons.menu_rounded,
          color: isDark ? Colors.white : AppColors.primaryNavy,
          size: 28,
        ),
      ),
    );
  }
}

class _YallaCarsLogo extends StatelessWidget {
  final bool isDark;

  const _YallaCarsLogo({required this.isDark});

  @override
  Widget build(BuildContext context) {
    // The user's specification:
    // Dark-logo.svg (Dark Navy text) is used on Light background (Light Mode)
    // Light-logo.svg (White text) is used on Dark background (Dark Mode)
    final logoAsset = isDark
        ? AppAssets.logoLightForDarkMode
        : AppAssets.logoDarkForLightMode;

    return SvgPicture.asset(
      logoAsset,
      height: 26.h,
      fit: BoxFit.contain,
      placeholderBuilder: (context) => SizedBox(
        height: 26.h,
        width: 140.w,
      ),
    );
  }
}

class _LanguageTogglePill extends StatelessWidget {
  final bool isDark;

  const _LanguageTogglePill({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final currentLocale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';
    final isArabic = currentLocale == 'ar';
    final label = isArabic ? 'AR' : 'EN';

    return InkWell(
      onTap: () async {
        HapticFeedback.selectionClick();
        final nextLocale = isArabic ? const Locale('en') : const Locale('ar');
        await context.setLocale(nextLocale);
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.primaryNavy,
              ),
            ),
            SizedBox(width: 3.w),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16.sp,
              color: isDark ? Colors.white70 : AppColors.textSecondaryLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileButton extends StatelessWidget {
  final bool isDark;
  final int unreadNotifications;
  final VoidCallback onTap;

  const _ProfileButton({
    required this.isDark,
    required this.unreadNotifications,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
              border: Border.all(
                color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
                width: 1.0,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.person_outline_rounded,
              color: isDark ? Colors.white : AppColors.primaryNavy,
              size: 21.sp,
            ),
          ),
          if (unreadNotifications > 0)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 10.r,
                height: 10.r,
                decoration: const BoxDecoration(
                  color: AppColors.emergencyRed,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
