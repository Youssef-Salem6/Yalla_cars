import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/localization_extension.dart';

enum HomeDisplayMode {
  orbital3d,
  servicesGrid,
}

class HomeModeTogglePills extends StatelessWidget {
  final bool isLookingForCar;
  final HomeDisplayMode displayMode;
  final ValueChanged<bool> onLookingForCarChanged;
  final VoidCallback onToggleDisplayMode;

  const HomeModeTogglePills({
    super.key,
    required this.isLookingForCar,
    required this.displayMode,
    required this.onLookingForCarChanged,
    required this.onToggleDisplayMode,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final lookingForCarLabel = isArabic ? 'ابحث عن سيارة' : 'Looking for a Car';
    final iOwnCarLabel = isArabic ? 'أمتلك سيارة' : 'I Own a Car';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Row(
            children: [
              // 1. Looking for a Car Pill
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onLookingForCarChanged(true);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    height: 44.h,
                    decoration: BoxDecoration(
                      gradient: isLookingForCar
                          ? const LinearGradient(
                              colors: [Color(0xFFF5B400), Color(0xFFD97706)],
                            )
                          : null,
                      color: isLookingForCar
                          ? null
                          : (isDark
                              ? const Color(0xFF141D28)
                              : Colors.white),
                      borderRadius: BorderRadius.circular(22.r),
                      border: Border.all(
                        color: isLookingForCar
                            ? AppColors.accentGold
                            : (isDark ? const Color(0xFF2A394D) : const Color(0xFFCBD5E1)),
                        width: 1.2,
                      ),
                      boxShadow: isLookingForCar
                          ? [
                              BoxShadow(
                                color: AppColors.accentGold.withValues(alpha: 0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_rounded,
                            size: 18.sp,
                            color: isLookingForCar
                                ? AppColors.primaryNavy
                                : (isDark ? Colors.white : AppColors.primaryNavy),
                          ),
                          SizedBox(width: 5.w),
                          Flexible(
                            child: Text(
                              lookingForCarLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.bold,
                                color: isLookingForCar
                                    ? AppColors.primaryNavy
                                    : (isDark ? Colors.white : AppColors.primaryNavy),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 10.w),

              // 2. I Own a Car Pill
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onLookingForCarChanged(false);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    height: 44.h,
                    decoration: BoxDecoration(
                      gradient: !isLookingForCar
                          ? const LinearGradient(
                              colors: [Color(0xFFF5B400), Color(0xFFD97706)],
                            )
                          : null,
                      color: !isLookingForCar
                          ? null
                          : (isDark
                              ? const Color(0xFF141D28)
                              : Colors.white),
                      borderRadius: BorderRadius.circular(22.r),
                      border: Border.all(
                        color: !isLookingForCar
                            ? AppColors.accentGold
                            : (isDark ? const Color(0xFF2A394D) : const Color(0xFFCBD5E1)),
                        width: 1.2,
                      ),
                      boxShadow: !isLookingForCar
                          ? [
                              BoxShadow(
                                color: AppColors.accentGold.withValues(alpha: 0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.directions_car_filled_rounded,
                            size: 18.sp,
                            color: !isLookingForCar
                                ? AppColors.primaryNavy
                                : (isDark ? Colors.white : AppColors.primaryNavy),
                          ),
                          SizedBox(width: 5.w),
                          Flexible(
                            child: Text(
                              iOwnCarLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.bold,
                                color: !isLookingForCar
                                    ? AppColors.primaryNavy
                                    : (isDark ? Colors.white : AppColors.primaryNavy),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 6.h),

          // Down / Up Arrow Toggle Button (switches between 3D Orbital view and Grid view)
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onToggleDisplayMode();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 3.h),
              color: Colors.transparent,
              child: AnimatedRotation(
                turns: displayMode == HomeDisplayMode.servicesGrid ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 250),
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 24.sp,
                  color: isDark ? Colors.white60 : Colors.black45,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
