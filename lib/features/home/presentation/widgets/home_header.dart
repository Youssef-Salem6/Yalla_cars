import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/notification_audio_service.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../../../core/widgets/loading_indicator.dart';

class HomeHeader extends StatelessWidget {
  final String userName;
  final String currentLocation;
  final int unreadNotifications;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onLocationTap;
  final bool isLocationLoading;
  final bool isGpsLocation;

  const HomeHeader({
    super.key,
    required this.userName,
    required this.currentLocation,
    this.unreadNotifications = 0,
    this.onNotificationTap,
    this.onLocationTap,
    this.isLocationLoading = false,
    this.isGpsLocation = false,
  });

  bool _isArabicLocale(BuildContext context) {
    try {
      return context.locale.languageCode == 'ar';
    } catch (_) {
      return (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') ==
          'ar';
    }
  }

  void _onToggleLanguage(BuildContext context) async {
    Locale currentLocale;
    try {
      currentLocale = context.locale;
    } catch (_) {
      currentLocale =
          Localizations.maybeLocaleOf(context) ?? const Locale('ar');
    }
    final nextLocale = currentLocale.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
    try {
      await context.setLocale(nextLocale);
    } catch (_) {}
    if (sl.isRegistered<DioClient>()) {
      sl<DioClient>().updateLocale(nextLocale.languageCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // User Avatar & Greeting
          Container(
            width: 46.w,
            height: 46.w,
            decoration: BoxDecoration(
              color: AppColors.primaryNavy,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accentGold, width: 1.5),
            ),
            child: Center(
              child: Text(
                userName.isNotEmpty ? userName[0] : 'أ',
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),

          // User Name & Location Pill
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'home.hello_user'.trOr('أهلاً، يا {} 👋', args: [userName]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                ),
                SizedBox(height: 3.h),

                // Location Pill (Automatic GPS detection - No options or dropdown)
                GestureDetector(
                  onTap: onLocationTap,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkSurface
                          : AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: isGpsLocation
                            ? AppColors.accentGold.withValues(alpha: 0.8)
                            : (isDark ? AppColors.borderDark : AppColors.borderLight),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isLocationLoading)
                          Padding(
                            padding: EdgeInsets.only(left: 4.w),
                            child: SizedBox(
                              width: 14.w,
                              height: 14.w,
                              child: const LoadingIndicator(
                                size: 14,
                                color: AppColors.accentGold,
                              ),
                            ),
                          )
                        else
                          Icon(
                            isGpsLocation
                                ? Icons.my_location_rounded
                                : Icons.location_on_rounded,
                            size: 13.sp,
                            color: AppColors.accentGold,
                          ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            isLocationLoading
                                ? 'home.locating'.trOr('جاري تحديد موقعك...')
                                : currentLocation,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Language Toggle Pill (عربي / EN)
          GestureDetector(
            onTap: () => _onToggleLanguage(context),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Text(
                _isArabicLocale(context) ? 'EN' : 'عربي',
                style: AppTextStyles.labelSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentGold,
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),

          // Notification Bell with Badge
          GestureDetector(
            onTap: () {
              if (sl.isRegistered<NotificationAudioService>()) {
                sl<NotificationAudioService>().playNotificationSound();
              }
              onNotificationTap?.call();
            },
            child: Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    size: 22.sp,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                  if (unreadNotifications > 0)
                    Positioned(
                      top: 7.h,
                      right: 7.w,
                      child: Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: const BoxDecoration(
                          color: AppColors.emergencyRed,
                          shape: BoxShape.circle,
                        ),
                        constraints: BoxConstraints(
                          minWidth: 15.w,
                          minHeight: 15.w,
                        ),
                        child: Text(
                          '$unreadNotifications',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.bold,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
