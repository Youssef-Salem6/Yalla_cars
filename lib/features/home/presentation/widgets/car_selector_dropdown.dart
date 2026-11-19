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
              color: AppColors.darkSurface,
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: const Color(0xFF283548),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Dropdown Chevron
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.white70,
                  size: 20,
                ),
                SizedBox(width: 8.w),

                // Vehicle Display Name (e.g. Hyundai Elantra 2022)
                Text(
                  activeCar.displayName,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.white,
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
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkSurface,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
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
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 18.h),

                // Sheet Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'home.switch_vehicle'.trOr('تبديل السيارة'),
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17.sp,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: Colors.white70),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),

                // List of Vehicles
                ...availableCars.map((car) {
                  final isSelected = car.id == activeCar.id;
                  return Container(
                    margin: EdgeInsets.only(bottom: 10.h),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.accentGold.withValues(alpha: 0.12)
                          : AppColors.darkCard,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: isSelected ? AppColors.accentGold : const Color(0xFF283548),
                        width: isSelected ? 1.5 : 1.0,
                      ),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                      leading: _BrandBadge(make: car.make, size: 28.r),
                      title: Text(
                        car.displayName,
                        style: TextStyle(
                          color: isSelected ? AppColors.accentGold : Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '${car.plateNumber} • ${car.currentOdometer} ${'common.km'.trOr('كم')}',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 12.sp,
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(Icons.check_circle_rounded, color: AppColors.accentGold)
                          : null,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        Navigator.pop(ctx);
                        onCarSelected(car);
                      },
                    ),
                  );
                }),

                SizedBox(height: 8.h),

                // Add Vehicle Button
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    if (onAddCarTap != null) {
                      onAddCarTap!();
                    }
                  },
                  icon: const Icon(Icons.add_rounded, color: AppColors.accentGold),
                  label: Text(
                    'home.service_add_car'.trOr('إضافة عربية جديدة'),
                    style: TextStyle(
                      color: AppColors.accentGold,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.accentGold, width: 1.5),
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
    return Container(
      width: dimension,
      height: dimension,
      decoration: const BoxDecoration(
        color: Colors.white12,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          Icons.directions_car_rounded,
          color: AppColors.accentGold,
          size: dimension * 0.7,
        ),
      ),
    );
  }
}
