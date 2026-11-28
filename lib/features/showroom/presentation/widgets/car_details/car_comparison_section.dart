import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/loading_indicator.dart';
import '../../../domain/entities/model_detail_entity.dart';

class CarComparisonSection extends StatelessWidget {
  final List<ModelComparisonEntity> comparisons;

  const CarComparisonSection({
    super.key,
    required this.comparisons,
  });

  @override
  Widget build(BuildContext context) {
    if (comparisons.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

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
                  isArabic ? 'مقارنة مع السيارات المنافسة' : 'Head-to-Head Comparison',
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

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: comparisons.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final comp = comparisons[index];
              return Container(
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF141D28) : Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0),
                    width: 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.20 : 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Head to Head Row
                    Row(
                      children: [
                        // Left Vehicle
                        Expanded(
                          child: _buildCarComparisonColumn(
                            isDark: isDark,
                            name: comp.left.name,
                            brandName: comp.left.brandName,
                            year: comp.left.year,
                            cover: comp.left.cover,
                          ),
                        ),

                        // VS Circle Badge
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Container(
                            width: 38.w,
                            height: 38.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFFF5B400), Color(0xFFD97706)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.accentGold.withValues(alpha: 0.4),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                'VS',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primaryNavy,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Right Vehicle
                        Expanded(
                          child: _buildCarComparisonColumn(
                            isDark: isDark,
                            name: comp.right.name,
                            brandName: comp.right.brandName,
                            year: comp.right.year,
                            cover: comp.right.cover,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12.h),

                    // Action Button
                    InkWell(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isArabic
                                  ? 'جاري تجهيز جدول المقارنة الشامل بين ${comp.left.name} و ${comp.right.name}'
                                  : 'Comparing ${comp.left.name} vs ${comp.right.name}...',
                            ),
                            backgroundColor: AppColors.primaryNavy,
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(10.r),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        decoration: BoxDecoration(
                          color: AppColors.accentGold.withValues(alpha: isDark ? 0.12 : 0.10),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: AppColors.accentGold.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isArabic ? 'عرض المقارنة التفصيلية' : 'Compare Specs',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                                color: isDark ? AppColors.accentGold : const Color(0xFFB45309),
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 14.sp,
                              color: isDark ? AppColors.accentGold : const Color(0xFFB45309),
                            ),
                          ],
                        ),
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

  Widget _buildCarComparisonColumn({
    required bool isDark,
    required String name,
    required String brandName,
    required int year,
    required String cover,
  }) {
    return Column(
      children: [
        Container(
          height: 64.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1B2636) : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: CachedNetworkImage(
              imageUrl: cover,
              fit: BoxFit.contain,
              placeholder: (_, __) => Center(
                child: LoadingIndicator(
                  size: 20.w,
                  color: AppColors.accentGold,
                ),
              ),
              errorWidget: (_, __, ___) => const Icon(
                Icons.directions_car_rounded,
                color: AppColors.accentGold,
                size: 28,
              ),
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          '$brandName $name',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : AppColors.primaryNavy,
          ),
        ),
        Text(
          'موديل $year',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 10.5.sp,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}
