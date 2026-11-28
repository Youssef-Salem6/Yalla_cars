import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';

/// 3-Column Services Grid matching the right-hand mockup phone in the design.
/// Contains the 11 automotive services arranged in a responsive, clean card layout.
class HomeServicesGridView extends StatelessWidget {
  final ActiveCarModel car;
  final ValueChanged<int>? onOdometerUpdated;
  final VoidCallback? onAddCarTap;

  const HomeServicesGridView({
    super.key,
    required this.car,
    this.onOdometerUpdated,
    this.onAddCarTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final items = [
      // Row 1: Odometer, Car Catalog, AI Car Doctor
      _ServiceGridItem(
        icon: Icons.speed_rounded,
        titleAr: 'العداد',
        titleEn: 'Odometer',
        onTap: () => _showOdometerDialog(context),
      ),
      _ServiceGridItem(
        icon: Icons.directions_car_rounded,
        titleAr: 'كتالوج العربية',
        titleEn: 'Car Catalog',
        onTap: () => context.push(RouteNames.carCatalog),
      ),
      _ServiceGridItem(
        icon: Icons.memory_rounded,
        titleAr: 'طبيب الأعطال',
        titleEn: 'AI Car Doctor',
        iconColor: const Color(0xFF38BDF8),
        onTap: () => context.push(RouteNames.aiDoctor),
      ),

      // Row 2: Service Centers, Spare Parts, SOS Tow (Emergency Red)
      _ServiceGridItem(
        icon: Icons.location_on_outlined,
        titleAr: 'مراكز الخدمة',
        titleEn: 'Service Centers',
        onTap: () => context.push(RouteNames.map),
      ),
      _ServiceGridItem(
        icon: Icons.settings_outlined,
        titleAr: 'قطع الغيار',
        titleEn: 'Spare Parts',
        onTap: () => context.push(RouteNames.marketplaces),
      ),
      _ServiceGridItem(
        icon: Icons.car_crash_rounded,
        titleAr: 'طلب ونش',
        titleEn: 'SOS Tow',
        isEmergency: true,
        iconColor: AppColors.emergencyRed,
        onTap: () => context.push(RouteNames.towTruckSos),
      ),

      // Row 3: Add Car, Sell Car, Maintenance Record
      _ServiceGridItem(
        icon: Icons.add_circle_outline_rounded,
        titleAr: 'إضافة عربية',
        titleEn: 'Add Car',
        iconColor: AppColors.accentGold,
        onTap: onAddCarTap ?? () => context.go(RouteNames.garage),
      ),
      _ServiceGridItem(
        icon: Icons.local_offer_outlined,
        titleAr: 'بيع العربية',
        titleEn: 'Sell Car',
        onTap: () => context.push(RouteNames.marketplaces),
      ),
      _ServiceGridItem(
        icon: Icons.assignment_outlined,
        titleAr: 'سجل الصيانة',
        titleEn: 'Maintenance Record',
        onTap: () => context.go(RouteNames.garage),
      ),

      // Row 4: Compare Cars, Car Showroom
      _ServiceGridItem(
        icon: Icons.balance_rounded,
        titleAr: 'مقارنة السيارات',
        titleEn: 'Compare Cars',
        onTap: () => context.push(RouteNames.carCatalog),
      ),
      _ServiceGridItem(
        icon: Icons.storefront_rounded,
        titleAr: 'معرض السيارات',
        titleEn: 'Car Showroom',
        iconColor: AppColors.accentGold,
        onTap: () => context.go(RouteNames.showroom),
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Column(
        children: [
          // Rows 1 to 3: 3 items each
          for (int rowIndex = 0; rowIndex < 3; rowIndex++) ...[
            Row(
              children: [
                for (int colIndex = 0; colIndex < 3; colIndex++) ...[
                  Expanded(
                    child: _buildServiceCard(
                      context,
                      items[rowIndex * 3 + colIndex],
                      isDark,
                      isArabic,
                    ),
                  ),
                  if (colIndex < 2) SizedBox(width: 10.w),
                ],
              ],
            ),
            SizedBox(height: 10.h),
          ],

          // Row 4: 2 items centered
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: _buildServiceCard(
                  context,
                  items[9],
                  isDark,
                  isArabic,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _buildServiceCard(
                  context,
                  items[10],
                  isDark,
                  isArabic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context,
    _ServiceGridItem item,
    bool isDark,
    bool isArabic,
  ) {
    final label = isArabic ? item.titleAr : item.titleEn;
    final isSos = item.isEmergency;

    final cardBg = isSos
        ? (isDark ? const Color(0xFF2A1517) : const Color(0xFFFEF2F2))
        : (isDark ? const Color(0xFF141D28) : Colors.white);

    final cardBorder = isSos
        ? (isDark ? const Color(0xFF991B1B) : const Color(0xFFFCA5A5))
        : (isDark ? const Color(0xFF223145) : const Color(0xFFE2E8F0));

    final iconColor = isSos
        ? AppColors.emergencyRed
        : (item.iconColor ?? (isDark ? Colors.white : AppColors.primaryNavy));

    final textColor = isSos
        ? (isDark ? const Color(0xFFFCA5A5) : const Color(0xFFDC2626))
        : (isDark ? Colors.white : AppColors.primaryNavy);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          item.onTap();
        },
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          height: 84.h,
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: cardBorder, width: 1.0),
            boxShadow: [
              BoxShadow(
                color: isSos
                    ? AppColors.emergencyRed.withValues(alpha: isDark ? 0.25 : 0.12)
                    : Colors.black.withValues(alpha: isDark ? 0.35 : 0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                size: 26.sp,
                color: iconColor,
              ),
              SizedBox(height: 6.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 10.5.sp,
                    fontWeight: isSos ? FontWeight.bold : FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showOdometerDialog(BuildContext context) {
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
                'home.service_odometer'.trOr('العداد'),
                style: TextStyle(
                  fontFamily: 'Cairo',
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
                    fontFamily: 'Cairo',
                    color: isDark ? Colors.white70 : AppColors.textSecondaryLight,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'كم',
                    suffixStyle: const TextStyle(
                      color: AppColors.accentGold,
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: const BorderSide(
                        color: AppColors.accentGold,
                        width: 1.5,
                      ),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'يرجى إدخال قراءة العداد';
                    }
                    final n = int.tryParse(val.trim());
                    if (n == null || n < 0) {
                      return 'يرجى إدخال رقم صحيح';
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
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: isDark ? Colors.white60 : Colors.black54,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  final newOdo = int.parse(controller.text.trim());
                  Navigator.pop(dialogCtx);
                  onOdometerUpdated?.call(newOdo);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGold,
                foregroundColor: AppColors.primaryNavy,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: const Text(
                'حفظ',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ServiceGridItem {
  final IconData icon;
  final String titleAr;
  final String titleEn;
  final VoidCallback onTap;
  final Color? iconColor;
  final bool isEmergency;

  const _ServiceGridItem({
    required this.icon,
    required this.titleAr,
    required this.titleEn,
    required this.onTap,
    this.iconColor,
    this.isEmergency = false,
  });
}
