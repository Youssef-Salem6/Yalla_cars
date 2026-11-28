import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../domain/entities/trim_detail_entity.dart';

class CarSpecsMatrix extends StatelessWidget {
  final TrimFactsEntity facts;

  const CarSpecsMatrix({
    super.key,
    required this.facts,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final items = [
      _SpecItem(
        icon: Icons.speed_rounded,
        labelAr: 'قوة المحرك',
        labelEn: 'Horsepower',
        value: '${facts.powerHp} حصان / HP',
        accentColor: AppColors.accentGold,
      ),
      _SpecItem(
        icon: Icons.local_gas_station_rounded,
        labelAr: 'سعة المحرك',
        labelEn: 'Engine CC',
        value: '${facts.engineCc} CC',
        accentColor: const Color(0xFF38BDF8),
      ),
      _SpecItem(
        icon: Icons.settings_input_component_rounded,
        labelAr: 'ناقل الحركة',
        labelEn: 'Transmission',
        value: facts.transmission.toUpperCase(),
        accentColor: AppColors.accentGold,
      ),
      _SpecItem(
        icon: Icons.swap_calls_rounded,
        labelAr: 'نظام الدفع',
        labelEn: 'Drivetrain',
        value: facts.drivetrain.toUpperCase(),
        accentColor: const Color(0xFF38BDF8),
      ),
      _SpecItem(
        icon: Icons.local_fire_department_rounded,
        labelAr: 'نوع الوقود',
        labelEn: 'Fuel Type',
        value: isArabic && facts.fuelType == 'petrol' ? 'بنزين Petrol' : facts.fuelType.toUpperCase(),
        accentColor: const Color(0xFFFB923C),
      ),
      _SpecItem(
        icon: Icons.event_seat_rounded,
        labelAr: 'عدد المقاعد',
        labelEn: 'Seats',
        value: isArabic ? '${facts.seats} مقاعد' : '${facts.seats} Seats',
        accentColor: AppColors.accentGold,
      ),
      _SpecItem(
        icon: Icons.sensor_door_outlined,
        labelAr: 'عدد الأبواب',
        labelEn: 'Doors',
        value: isArabic ? '${facts.doors} أبواب' : '${facts.doors} Doors',
        accentColor: const Color(0xFF38BDF8),
      ),
      _SpecItem(
        icon: Icons.directions_car_rounded,
        labelAr: 'هيكل السيارة',
        labelEn: 'Body Style',
        value: facts.bodyStyle.toUpperCase(),
        accentColor: AppColors.accentGold,
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4.w,
                height: 18.h,
                decoration: BoxDecoration(
                  color: AppColors.accentGold,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  isArabic ? 'المواصفات الفنية ومحرك السيارة' : 'Key Specifications',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.primaryNavy,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          // 2-Column Luxury Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
              mainAxisExtent: 74.h,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF141D28) : Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0),
                    width: 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.20 : 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38.w,
                      height: 38.w,
                      decoration: BoxDecoration(
                        color: item.accentColor.withValues(alpha: isDark ? 0.15 : 0.10),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.accentColor,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isArabic ? item.labelAr : item.labelEn,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 10.5.sp,
                              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            item.value,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : AppColors.primaryNavy,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SpecItem {
  final IconData icon;
  final String labelAr;
  final String labelEn;
  final String value;
  final Color accentColor;

  const _SpecItem({
    required this.icon,
    required this.labelAr,
    required this.labelEn,
    required this.value,
    required this.accentColor,
  });
}
