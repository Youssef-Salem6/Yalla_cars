import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';

class CarSelectorDropdown extends StatelessWidget {
  final ActiveCarModel activeCar;
  final List<ActiveCarModel> availableCars;
  final ValueChanged<ActiveCarModel> onCarSelected;
  final VoidCallback? onAddCarTap;

  const CarSelectorDropdown({
    super.key,
    required this.activeCar,
    required this.availableCars,
    required this.onCarSelected,
    this.onAddCarTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            _showCarPickerBottomSheet(context);
          },
          borderRadius: BorderRadius.circular(24.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.backgroundWhite,
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: isDark ? const Color(0xFF283548) : AppColors.borderLight,
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Dropdown Chevron
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: isDark ? Colors.white70 : AppColors.textSecondaryLight,
                  size: 20,
                ),
                SizedBox(width: 8.w),

                // Vehicle Display Name (e.g. Hyundai Elantra 2022)
                Text(
                  activeCar.displayName,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(width: 10.w),

                // Brand / Car Icon Badge
                _BrandBadge(make: activeCar.make),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showCarPickerBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.backgroundWhite,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Container(
            constraints: BoxConstraints(
              maxHeight: 0.75.sh,
            ),
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white24 : Colors.black12,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 14.h),

                // Sheet Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'home.switch_vehicle'.trOr('تبديل السيارة'),
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimaryLight,
                        fontWeight: FontWeight.bold,
                        fontSize: 17.sp,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        color: isDark ? Colors.white70 : AppColors.textSecondaryLight,
                      ),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),

                // Scrollable List of Vehicles
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: availableCars.length,
                    itemBuilder: (context, index) {
                      final car = availableCars[index];
                      final isSelected = car.id == activeCar.id;

                      final cardColor = isSelected
                          ? AppColors.accentGold.withValues(alpha: isDark ? 0.12 : 0.08)
                          : (isDark ? AppColors.darkCard : AppColors.surfaceGrey);

                      final borderColor = isSelected
                          ? AppColors.accentGold
                          : (isDark ? const Color(0xFF283548) : AppColors.borderLight);

                      return Container(
                        margin: EdgeInsets.only(bottom: 10.h),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: borderColor,
                            width: isSelected ? 1.5 : 1.0,
                          ),
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 4.h),
                          leading: _BrandBadge(make: car.make, size: 28.r),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  car.displayName,
                                  style: TextStyle(
                                    color: isSelected
                                        ? (isDark ? AppColors.accentGold : AppColors.goldDark)
                                        : (isDark ? Colors.white : AppColors.textPrimaryLight),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 6.w, vertical: 2.h),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.accentGold.withValues(alpha: 0.2)
                                      : (isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.04)),
                                  borderRadius: BorderRadius.circular(6.r),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.accentGold
                                        : (isDark ? Colors.white24 : AppColors.borderLight),
                                    width: 0.8,
                                  ),
                                ),
                                child: Text(
                                  '3D Live',
                                  style: TextStyle(
                                    color: isSelected
                                        ? (isDark ? AppColors.accentGold : AppColors.goldDark)
                                        : (isDark ? Colors.white70 : AppColors.textSecondaryLight),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Text(
                            '${car.plateNumber} • ${car.currentOdometer} ${'common.km'.trOr('كم')}',
                            style: TextStyle(
                              color: isDark ? Colors.white60 : AppColors.textSecondaryLight,
                              fontSize: 12.sp,
                            ),
                          ),
                          trailing: isSelected
                              ? const Icon(Icons.check_circle_rounded,
                                  color: AppColors.accentGold)
                              : null,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            Navigator.pop(ctx);
                            onCarSelected(car);
                          },
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 10.h),

                // Add Vehicle Button
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    if (onAddCarTap != null) {
                      onAddCarTap!();
                    }
                  },
                  icon: const Icon(Icons.add_rounded,
                      color: AppColors.accentGold),
                  label: Text(
                    'home.service_add_car'.trOr('إضافة عربية جديدة'),
                    style: TextStyle(
                      color: isDark ? AppColors.accentGold : AppColors.goldDark,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                        color: AppColors.accentGold, width: 1.5),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BrandBadge extends StatelessWidget {
  final String make;
  final double? size;

  const _BrandBadge({required this.make, this.size});

  @override
  Widget build(BuildContext context) {
    final dimension = size ?? 22.r;
    final lower = make.toLowerCase();

    IconData icon = Icons.directions_car_rounded;
    Color color = AppColors.accentGold;

    if (lower.contains('ferrari')) {
      icon = Icons.local_fire_department_rounded;
      color = const Color(0xFFEF4444);
    } else if (lower.contains('dodge')) {
      icon = Icons.whatshot_rounded;
      color = const Color(0xFFF97316);
    } else if (lower.contains('suzuki')) {
      icon = Icons.directions_car_filled_rounded;
      color = const Color(0xFF06B6D4);
    } else if (lower.contains('porsche')) {
      icon = Icons.sports_motorsports_rounded;
      color = const Color(0xFFFF9E00);
    } else if (lower.contains('police')) {
      icon = Icons.local_police_rounded;
      color = const Color(0xFF38BDF8);
    } else if (lower.contains('مرسيدس') || lower.contains('mercedes')) {
      icon = Icons.star_rounded;
      color = const Color(0xFF64748B);
    } else if (lower.contains('lamborghini')) {
      icon = Icons.flash_on_rounded;
      color = AppColors.accentGold;
    } else if (lower.contains('hyundai')) {
      icon = Icons.directions_car_rounded;
      color = const Color(0xFF0284C7);
    }

    return Container(
      width: dimension,
      height: dimension,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(
          color: color.withValues(alpha: 0.5),
          width: 0.8,
        ),
      ),
      child: Center(
        child: Icon(
          icon,
          color: color,
          size: dimension * 0.65,
        ),
      ),
    );
  }
}
