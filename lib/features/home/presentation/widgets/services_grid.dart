import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';

class ServiceItemData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color bgTint;
  final String routePath;

  const ServiceItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.bgTint,
    required this.routePath,
  });
}

class ServicesGrid extends StatelessWidget {
  final ValueChanged<ServiceItemData>? onServiceTap;

  const ServicesGrid({
    super.key,
    this.onServiceTap,
  });

  static const List<ServiceItemData> services = [
    ServiceItemData(
      title: 'صيانة وميكانيكا',
      subtitle: 'أفضل الورش المعتمدة',
      icon: Icons.build_circle_rounded,
      iconColor: AppColors.accentGold,
      bgTint: Color(0x1FF5B400),
      routePath: RouteNames.map,
    ),
    ServiceItemData(
      title: 'إطارات وبطاريات',
      subtitle: 'تغيير فوري عند بيتك',
      icon: Icons.tire_repair_rounded,
      iconColor: Color(0xFF3B82F6),
      bgTint: Color(0x1F3B82F6),
      routePath: RouteNames.marketplaces,
    ),
    ServiceItemData(
      title: 'قطع غيار أصلية',
      subtitle: 'جديد واستيراد بالضمان',
      icon: Icons.settings_suggest_rounded,
      iconColor: Color(0xFF10B981),
      bgTint: Color(0x1F10B981),
      routePath: RouteNames.marketplaces,
    ),
    ServiceItemData(
      title: 'بنزينات ومغاسل',
      subtitle: 'أقرب محطة غاز وبنزين',
      icon: Icons.local_gas_station_rounded,
      iconColor: Color(0xFFF97316),
      bgTint: Color(0x1FF97316),
      routePath: RouteNames.map,
    ),
    ServiceItemData(
      title: 'بيع وشراء سيارات',
      subtitle: 'سوق السيارات والـ 3D',
      icon: Icons.directions_car_filled_rounded,
      iconColor: AppColors.accentGold,
      bgTint: Color(0x1FF5B400),
      routePath: RouteNames.carCatalog,
    ),
    ServiceItemData(
      title: 'تعليم قيادة وتأجير',
      subtitle: 'مدربون ومدارس معتمدة',
      icon: Icons.school_rounded,
      iconColor: Color(0xFF8B5CF6),
      bgTint: Color(0x1F8B5CF6),
      routePath: RouteNames.marketplaces,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الخدمات السريعة',
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  'كل ما تحتاجه سيارتك',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          // 2 columns x 3 rows Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              mainAxisExtent: 78.h, // touch-friendly (exceeds min 52dp)
            ),
            itemBuilder: (context, index) {
              final item = services[index];
              return _ServiceCard(
                item: item,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  if (onServiceTap != null) {
                    onServiceTap!(item);
                  } else {
                    context.push(item.routePath);
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final ServiceItemData item;
  final bool isDark;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.item,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isDark ? AppColors.darkSurface : AppColors.surfaceGrey,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: item.bgTint,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  item.icon,
                  color: item.iconColor,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: 10.sp,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
