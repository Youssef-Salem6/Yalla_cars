import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/notification_audio_service.dart';
import '../../../../core/theme/text_styles.dart';

class HomeHeader extends StatelessWidget {
  final String userName;
  final String currentLocation;
  final int unreadNotifications;
  final VoidCallback? onNotificationTap;

  const HomeHeader({
    super.key,
    required this.userName,
    required this.currentLocation,
    this.unreadNotifications = 0,
    this.onNotificationTap,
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

  void _showLocationPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final locations = [
      'القاهرة، المعادي 📍',
      'القاهرة، التجمع الخامس 📍',
      'القاهرة، مدينة نصر 📍',
      'الجيزة، الشيخ زايد 📍',
      'الجيزة، الدقي 📍',
      'الإسكندرية، سموحة 📍',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : AppColors.backgroundWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.borderDark : AppColors.borderLight,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'اختر موقعك الحالي',
                  style: AppTextStyles.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),
                ...locations.map(
                  (loc) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.location_on_rounded,
                      color: AppColors.accentGold,
                    ),
                    title: Text(loc, style: AppTextStyles.bodyLarge),
                    trailing: loc == '$currentLocation 📍'
                        ? const Icon(Icons.check_circle_rounded,
                            color: AppColors.accentGold)
                        : null,
                    onTap: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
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
                  'أهلاً، يا $userName 👋',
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
                GestureDetector(
                  onTap: () => _showLocationPicker(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkSurface
                          : AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          size: 13.sp,
                          color: AppColors.accentGold,
                        ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            currentLocation,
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
                        SizedBox(width: 2.w),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 14.sp,
                          color: AppColors.accentGold,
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
