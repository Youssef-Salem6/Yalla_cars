import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';

class ActiveCarCard extends StatelessWidget {
  final ActiveCarModel car;
  final ValueChanged<int>? onOdometerUpdated;
  final VoidCallback? onCarTap;

  const ActiveCarCard({
    super.key,
    required this.car,
    this.onOdometerUpdated,
    this.onCarTap,
  });

  void _showOdometerDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller =
        TextEditingController(text: car.currentOdometer.toString());
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor:
              isDark ? AppColors.primaryNavy : AppColors.cardLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.r),
            side: const BorderSide(color: AppColors.accentGold, width: 1.2),
          ),
          title: Row(
            children: [
              const Icon(Icons.speed_rounded, color: AppColors.accentGold),
              SizedBox(width: 8.w),
              Text(
                'تحديث قراءة العداد',
                style: AppTextStyles.titleMedium.copyWith(
                  color: isDark
                      ? AppColors.backgroundWhite
                      : AppColors.textPrimaryLight,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أدخل القراءة الحالية لعداد الكيلومترات (كم):',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: isDark
                        ? AppColors.accentGold
                        : const Color(0xFF996B00),
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'كم',
                    suffixStyle: AppTextStyles.labelMedium.copyWith(
                      color: isDark
                          ? AppColors.accentGold
                          : const Color(0xFF996B00),
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    fillColor: isDark
                        ? AppColors.darkSurface
                        : AppColors.surfaceGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                        color: AppColors.accentGold,
                        width: 1.5,
                      ),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'يرجى إدخال القراءة';
                    }
                    final numVal = int.tryParse(val.trim());
                    if (numVal == null) return 'قيمة غير صحيحة';
                    if (numVal < car.currentOdometer) {
                      return 'لا يمكن إدخال قراءة أقل من الحالية (${car.currentOdometer})';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(
                'إلغاء',
                style: AppTextStyles.labelMedium.copyWith(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGold,
                foregroundColor: AppColors.primaryNavy,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  final newOdo = int.parse(controller.text.trim());
                  Navigator.pop(dialogCtx);
                  onOdometerUpdated?.call(newOdo);
                }
              },
              child: const Text('تحديث الآن'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final healthPercent = car.oilHealthPercent.clamp(0.0, 1.0);
    final isGoodHealth = healthPercent >= 0.5;

    return InkWell(
      onTap: onCarTap,
      borderRadius: BorderRadius.circular(22.r),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        padding: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.primaryNavy : AppColors.cardLight,
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(
            color: AppColors.accentGold.withValues(alpha: isDark ? 0.8 : 0.9),
            width: 1.4,
          ),
          boxShadow: isDark
              ? [
                  BoxShadow(
                    color: AppColors.primaryNavy.withValues(alpha: 0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: AppColors.accentGold.withValues(alpha: 0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.07),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                  BoxShadow(
                    color: AppColors.accentGold.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Car Name & Active Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.directions_car_filled_rounded,
                            color: AppColors.accentGold,
                            size: 18.sp,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            'home.active_car_title'.trOr('سيارتك النشطة'),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.accentGold,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '${car.make} ${car.model}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleLarge.copyWith(
                          color: isDark
                              ? AppColors.backgroundWhite
                              : AppColors.textPrimaryLight,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'home.year_model'.trOr('موديل سنة {}', args: [car.year.toString()]),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                ),

                // Egyptian License Plate Widget
                _buildEgyptianPlate(car.plateLetters, car.plateNumbers),
              ],
            ),

            SizedBox(height: 18.h),

            // Odometer Row & Update Action
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isDark ? AppColors.navyLight : AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.speed_rounded,
                          color: AppColors.accentGold,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'home.current_odometer'.trOr('العداد الحالي'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondaryDark,
                                  fontSize: 10.sp,
                                ),
                              ),
                              Text(
                                '${car.currentOdometer.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} ${'common.km'.trOr('كم')}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.titleMedium.copyWith(
                                  color: isDark
                                      ? AppColors.backgroundWhite
                                      : AppColors.textPrimaryLight,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  InkWell(
                    onTap: () => _showOdometerDialog(context),
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: AppColors.accentGold,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'home.update_odometer'.trOr('تحديث العداد'),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: isDark
                                  ? AppColors.accentGold
                                  : const Color(0xFF996B00),
                              fontWeight: FontWeight.bold,
                              fontSize: 11.sp,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.refresh_rounded,
                            color: isDark
                                ? AppColors.accentGold
                                : const Color(0xFF996B00),
                            size: 14.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Oil Health Progress Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.oil_barrel_outlined,
                        size: 15.sp,
                        color: isGoodHealth
                            ? (isDark
                                ? AppColors.accentGold
                                : const Color(0xFFD99B00))
                            : AppColors.emergencyRed,
                      ),
                      SizedBox(width: 6.w),
                      Flexible(
                        child: Text(
                          'home.oil_health_title'.trOr('صحة الزيت والخدمة القادمة'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isDark
                                ? AppColors.backgroundWhite
                                : AppColors.textPrimaryLight,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  '${(healthPercent * 100).toInt()}% (${(Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar' ? car.oilHealthStatusLabel : (healthPercent >= 0.75 ? 'home.oil_status_excellent'.trOr('ممتاز') : 'home.oil_status_good'.trOr('جيد'))})',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isGoodHealth
                        ? (isDark
                            ? AppColors.accentGold
                            : const Color(0xFFD99B00))
                        : AppColors.emergencyRed,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),

            // Dual-tone Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(6.r),
              child: LinearProgressIndicator(
                value: healthPercent,
                minHeight: 8.h,
                backgroundColor:
                    isDark ? AppColors.navyDark : const Color(0xFFE2E8F0),
                valueColor: AlwaysStoppedAnimation<Color>(
                  isGoodHealth
                      ? AppColors.accentGold
                      : AppColors.emergencyRed,
                ),
              ),
            ),
            SizedBox(height: 6.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'home.after_km'.trOr('بعد {} كم', args: [car.distanceUntilOilChange.toString()]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.accentGold,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Flexible(
                  child: Text(
                    'home.maintenance_at'.trOr('الصيانة عند: {} كم', args: [car.nextOilOdometer.toString()]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondaryDark,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Authentic Egyptian License Plate Widget (مصر EGY | س ق د 9821)
  Widget _buildEgyptianPlate(String letters, String numbers) {
    return Container(
      constraints: BoxConstraints(minWidth: 105.w, maxWidth: 130.w),
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: Colors.black87, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Upper Light Blue Banner (Private Egyptian Vehicle)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
            decoration: BoxDecoration(
              color: const Color(0xFF0288D1),
              borderRadius: BorderRadius.vertical(top: Radius.circular(4.r)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'EGY',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 8.sp,
                    letterSpacing: 0.8,
                  ),
                ),
                Text(
                  'مــصـر',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 8.sp,
                  ),
                ),
              ],
            ),
          ),

          // Lower Section with Divider (Letters on left, numbers on right in LTR or vice versa)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    letters,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: 1,
                  height: 14.h,
                  color: Colors.black45,
                ),
                Flexible(
                  child: Text(
                    numbers,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.sp,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
