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
                iconColor: const Color(0xFF38BDF8),
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.aiDoctor);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_catalog'.trOr('كتالوج العربية'),
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFF60A5FA),
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.carCatalog);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_maintenance_short'.trOr('الصيانة'),
                icon: Icons.build_rounded,
                iconColor: const Color(0xFF38BDF8),
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.map);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_odometer'.trOr('عداد الكيلومترات'),
                icon: Icons.speed_rounded,
                iconColor: Colors.white,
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
                iconColor: Colors.white,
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
                iconColor: Colors.white,
                backgroundColor: const Color(0xFF4D141A),
                borderColor: AppColors.emergencyRed,
                isHighlighted: true,
                onTap: () {
                  HapticFeedback.heavyImpact();
                  context.push(RouteNames.towTruckSos);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_spare_parts'.trOr('قطع الغيار'),
                icon: Icons.settings_suggest_rounded,
                iconColor: Colors.white,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_service_centers'.trOr('مراكز الخدمة'),
                icon: Icons.location_on_rounded,
                iconColor: Colors.white,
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
                iconColor: AppColors.accentGold,
                backgroundColor: const Color(0xFF38260D),
                borderColor: AppColors.accentGold,
                textColor: AppColors.accentGold,
                isHighlighted: true,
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
                iconColor: Colors.white,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_price_valuation'.trOr('تقييم السعر'),
                icon: Icons.sell_rounded,
                iconColor: Colors.white,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_car_comparison'.trOr('مقارنة السيارات'),
                icon: Icons.balance_rounded,
                iconColor: Colors.white,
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
    Color? backgroundColor,
    Color? borderColor,
    Color? textColor,
    bool isHighlighted = false,
  }) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          splashColor: (borderColor ?? AppColors.accentGold).withValues(alpha: 0.2),
          child: Container(
            height: 76.h,
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: backgroundColor ?? AppColors.darkSurface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: borderColor ?? const Color(0xFF223145),
                width: isHighlighted ? 1.5 : 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isHighlighted ? 0.4 : 0.2),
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
                    color: textColor ?? Colors.white,
                    fontSize: 10.sp,
                    fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w500,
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
    final controller = TextEditingController(text: '${car.currentOdometer}');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: AppColors.darkSurface,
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
                  color: Colors.white,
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
                    color: Colors.white70,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'common.km'.trOr('كم'),
                    suffixStyle: TextStyle(
                      color: AppColors.accentGold,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                    filled: true,
                    fillColor: AppColors.darkCard,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(color: Color(0xFF283548)),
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
                style: const TextStyle(color: Colors.white60),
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

