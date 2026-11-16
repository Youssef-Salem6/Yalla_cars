import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';

class QuickToolItem {
  final String title;
  final String icon;
  final String subtitle;
  final VoidCallback? onTap;

  const QuickToolItem({
    required this.title,
    required this.icon,
    required this.subtitle,
    this.onTap,
  });
}

class QuickToolsStrip extends StatelessWidget {
  const QuickToolsStrip({super.key});

  void _showFuelPrices(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : AppColors.backgroundWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        final prices = [
          {'fuel': 'بنزين 95', 'price': '17.00 ج.م / لتر', 'trend': 'مستقر'},
          {'fuel': 'بنزين 92', 'price': '15.25 ج.م / لتر', 'trend': 'مستقر'},
          {'fuel': 'بنزين 80', 'price': '13.75 ج.م / لتر', 'trend': 'مستقر'},
          {'fuel': 'سولار', 'price': '13.50 ج.م / لتر', 'trend': 'مستقر'},
          {'fuel': 'غاز طبيعي', 'price': '7.00 ج.م / م³', 'trend': 'مستقر'},
        ];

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
                Row(
                  children: [
                    const Icon(
                      Icons.local_gas_station_rounded,
                      color: AppColors.accentGold,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'أسعار الوقود الرسمية في مصر اليوم',
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                ...prices.map(
                  (p) => Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkSurface
                          : AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          p['fuel']!,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          p['price']!,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.accentGold,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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

  void _showParkingFinder(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor:
            isDark ? AppColors.primaryNavy : AppColors.cardLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.r),
          side: const BorderSide(color: AppColors.accentGold, width: 1.2),
        ),
        title: Row(
          children: [
            const Icon(Icons.local_parking_rounded,
                color: AppColors.accentGold),
            SizedBox(width: 8.w),
            Text(
              'أين ركنت سيارتي؟ 🅿️',
              style: AppTextStyles.titleMedium.copyWith(
                color: isDark
                    ? AppColors.backgroundWhite
                    : AppColors.textPrimaryLight,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تم حفظ آخر موقع لركنة سيارتك عبر الـ GPS بنجاح:',
              style: AppTextStyles.bodySmall.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkSurface
                    : AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: isDark
                      ? AppColors.borderDark
                      : AppColors.borderLight,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.emergencyRed,
                    size: 20,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'شارع 9، المعادي، القاهرة (قبل 45 دقيقة)',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark
                            ? AppColors.backgroundWhite
                            : AppColors.textPrimaryLight,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'إغلاق',
              style: TextStyle(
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
            ),
            onPressed: () {
              Navigator.pop(ctx);
              context.push(RouteNames.map);
            },
            child: const Text('عرض في الخريطة'),
          ),
        ],
      ),
    );
  }

  void _showTireCalculator(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor:
            isDark ? AppColors.primaryNavy : AppColors.cardLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.r),
          side: const BorderSide(color: AppColors.accentGold, width: 1.2),
        ),
        title: Row(
          children: [
            const Icon(Icons.tire_repair_rounded,
                color: AppColors.accentGold),
            SizedBox(width: 8.w),
            Text(
              'حاسبة الكاوتش وضغط الهواء 🛞',
              style: AppTextStyles.titleMedium.copyWith(
                color: isDark
                    ? AppColors.backgroundWhite
                    : AppColors.textPrimaryLight,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'المقاس الموصى به لسيارتك (مرسيدس C180):',
              style: AppTextStyles.bodySmall.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              '• أمامي: 225/45 R18 (ضغط 32 PSI)',
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark
                    ? AppColors.accentGold
                    : const Color(0xFF996B00),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              '• خلفي: 245/40 R18 (ضغط 34 PSI)',
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark
                    ? AppColors.accentGold
                    : const Color(0xFF996B00),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentGold,
              foregroundColor: AppColors.primaryNavy,
            ),
            onPressed: () => Navigator.pop(ctx),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final tools = [
      QuickToolItem(
        title: 'home.tool_parking'.trOr('أين ركنت سيارتي'),
        icon: '🅿️',
        subtitle: 'home.tool_parking_desc'.trOr('المعادي، القاهرة'),
        onTap: () => _showParkingFinder(context),
      ),
      QuickToolItem(
        title: 'home.tool_fuel'.trOr('أسعار البنزين اليوم'),
        icon: '⛽',
        subtitle: '92: 15.25 ج.م',
        onTap: () => _showFuelPrices(context),
      ),
      QuickToolItem(
        title: 'home.tool_tires'.trOr('حاسبة الكاوتش'),
        icon: '🛞',
        subtitle: '32 PSI موصى به',
        onTap: () => _showTireCalculator(context),
      ),
      QuickToolItem(
        title: 'home.tool_compare'.trOr('مقارنة سيارات'),
        icon: '⚖️',
        subtitle: 'مواصفات وأسعار',
        onTap: () => context.push(RouteNames.carCatalog),
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'home.quick_tools_title'.trOr('أدوات سريعة للسائق'),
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
                    'يومية ومفيدة',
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
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 72.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              scrollDirection: Axis.horizontal,
              itemCount: tools.length,
              separatorBuilder: (context, index) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                final tool = tools[index];
                return InkWell(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    tool.onTap?.call();
                  },
                  borderRadius: BorderRadius.circular(14.r),
                  child: Container(
                    width: 155.w,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkSurface
                          : AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          tool.icon,
                          style: TextStyle(fontSize: 22.sp),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tool.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.bodySmall.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? AppColors.textPrimaryDark
                                      : AppColors.textPrimaryLight,
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                tool.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.bodySmall.copyWith(
                                  fontSize: 10.sp,
                                  color: AppColors.accentGold,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
