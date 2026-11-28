import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';

class ServicesGrid4x3 extends StatelessWidget {
  final ActiveCarModel car;
  final ValueChanged<int>? onOdometerUpdated;
  final VoidCallback? onAddCarTap;

  const ServicesGrid4x3({
    super.key,
    required this.car,
    this.onOdometerUpdated,
    this.onAddCarTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultIconColor = isDark ? Colors.white : AppColors.primaryNavy;
    final defaultTextColor = isDark ? Colors.white : AppColors.textPrimaryLight;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.backgroundWhite;
    final cardBorder = isDark ? const Color(0xFF223145) : AppColors.borderLight;

    // SOS card theme colors
    final sosBg = isDark ? const Color(0xFF4D141A) : const Color(0xFFFEF2F2);
    final sosBorder = AppColors.emergencyRed;
    final sosIconColor = isDark ? Colors.white : AppColors.emergencyRed;
    final sosTextColor = isDark ? Colors.white : const Color(0xFFDC2626);

    // Add Car card theme colors
    final addCarBg = isDark ? const Color(0xFF38260D) : const Color(0xFFFEF9C3);
    final addCarBorder = AppColors.accentGold;
    final addCarColor = isDark ? AppColors.accentGold : const Color(0xFFB45309);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        children: [
          // Row 1: AI Car, كتالوج العربية, الصيانة, عداد الكيلومترات
          Row(
            children: [
              _buildServiceCard(
                title: 'home.service_ai_doctor_short'.trOr('تشخيص الأعطال'),
                subTitle: 'AI Car',
                icon: Icons.memory_rounded,
                iconColor: const Color(0xFF0284C7),
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.aiDoctor);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_catalog'.trOr('كتالوج العربية'),
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFF2563EB),
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.carCatalog);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_maintenance_short'.trOr('الصيانة'),
                icon: Icons.build_rounded,
                iconColor: const Color(0xFF0284C7),
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.map);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_odometer'.trOr('عداد الكيلومترات'),
                icon: Icons.speed_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () => _showOdometerUpdateDialog(context),
              ),
            ],
          ),

          SizedBox(height: 8.h),

          // Row 2: سجل الصيانة, طلب ونش (SOS), قطع الغيار, مراكز الخدمة
          Row(
            children: [
              _buildServiceCard(
                title: 'home.service_maintenance_history'.trOr('سجل الصيانة'),
                icon: Icons.assignment_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.go(RouteNames.garage);
                },
              ),
              SizedBox(width: 8.w),
              // SPECIAL RED SOS CARD
              _buildServiceCard(
                title: 'home.service_tow_sos'.trOr('طلب ونش (SOS)'),
                icon: Icons.car_crash_rounded,
                iconColor: sosIconColor,
                backgroundColor: sosBg,
                borderColor: sosBorder,
                textColor: sosTextColor,
                isHighlighted: true,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.heavyImpact();
                  context.push(RouteNames.towTruckSos);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_spare_parts'.trOr('قطع الغيار'),
                icon: Icons.settings_suggest_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_service_centers'.trOr('مراكز الخدمة'),
                icon: Icons.location_on_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.map);
                },
              ),
            ],
          ),

          SizedBox(height: 8.h),

          // Row 3: إضافة عربية, بيع العربية, تقييم السعر, مقارنة السيارات
          Row(
            children: [
              // SPECIAL GOLD ADD CAR CARD
              _buildServiceCard(
                title: 'home.service_add_car'.trOr('إضافة عربية'),
                icon: Icons.balance_rounded,
                iconColor: addCarColor,
                backgroundColor: addCarBg,
                borderColor: addCarBorder,
                textColor: addCarColor,
                isHighlighted: true,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.mediumImpact();
                  if (onAddCarTap != null) {
                    onAddCarTap!();
                  } else {
                    context.go(RouteNames.garage);
                  }
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_sell_car'.trOr('بيع العربية'),
                icon: Icons.directions_car_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_price_valuation'.trOr('تقييم السعر'),
                icon: Icons.sell_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_car_comparison'.trOr('مقارنة السيارات'),
                icon: Icons.balance_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                backgroundColor: cardBg,
                borderColor: cardBorder,
                textColor: defaultTextColor,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.carCatalog);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard({
    required String title,
    String? subTitle,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    required bool isDark,
    Color? backgroundColor,
    Color? borderColor,
    Color? textColor,
    bool isHighlighted = false,
  }) {
    final bg = backgroundColor ?? (isDark ? AppColors.darkSurface : AppColors.backgroundWhite);
    final border = borderColor ?? (isDark ? const Color(0xFF223145) : AppColors.borderLight);

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          splashColor: (borderColor ?? AppColors.accentGold).withValues(alpha: 0.15),
          child: Container(
            height: 76.h,
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: border,
                width: isHighlighted ? 1.5 : 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: isDark ? (isHighlighted ? 0.4 : 0.2) : (isHighlighted ? 0.08 : 0.04),
                  ),
                  blurRadius: isHighlighted ? 8 : 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: iconColor,
                  size: 22.sp,
                ),
                SizedBox(height: 5.h),
                if (subTitle != null) ...[
                  Text(
                    subTitle,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      color: iconColor,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.bold,
                      height: 1.0,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 2.h),
                ],
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: textColor ?? (isDark ? Colors.white : AppColors.textPrimaryLight),
                    fontSize: 10.sp,
                    fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w600,
                    height: 1.15,
                  ),
                  maxLines: subTitle != null ? 1 : 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showOdometerUpdateDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = TextEditingController(text: '${car.currentOdometer}');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkSurface : AppColors.backgroundWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.r),
            side: const BorderSide(color: AppColors.accentGold, width: 1.2),
          ),
          title: Row(
            children: [
              const Icon(Icons.speed_rounded, color: AppColors.accentGold),
              SizedBox(width: 8.w),
              Text(
                'home.update_odometer'.trOr('تحديث قراءة العداد'),
                style: AppTextStyles.titleMedium.copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimaryLight,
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
                  style: TextStyle(
                    color: isDark ? Colors.white70 : AppColors.textSecondaryLight,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'common.km'.trOr('كم'),
                    suffixStyle: const TextStyle(
                      color: AppColors.goldDark,
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    fillColor: isDark ? AppColors.darkCard : AppColors.surfaceGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: isDark ? const Color(0xFF283548) : AppColors.borderLight,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(color: AppColors.accentGold, width: 1.5),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى كتابة رقم العداد';
                    }
                    final parsed = int.tryParse(value.trim());
                    if (parsed == null || parsed < 0) {
                      return 'يرجى إدخال رقم عداد صحيح';
                    }
                    if (parsed < car.currentOdometer) {
                      return 'لا يمكن أن تكون القراءة الجديدة أقل من السابقة';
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
                'common.cancel'.trOr('إلغاء'),
                style: TextStyle(
                  color: isDark ? Colors.white60 : AppColors.textSecondaryLight,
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
                  HapticFeedback.mediumImpact();
                  Navigator.pop(dialogCtx);
                  if (onOdometerUpdated != null) {
                    onOdometerUpdated!(newOdo);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم تحديث عداد السيارة بنجاح إلى $newOdo كم'),
                      backgroundColor: AppColors.successGreen,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: Text(
                'common.confirm'.trOr('تأكيد'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}
