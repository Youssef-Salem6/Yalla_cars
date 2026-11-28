import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/entities/brand_entity.dart';
import 'all_brands_sheet.dart';

class TopBrandsBar extends StatelessWidget {
  final List<BrandEntity> brands;
  final String? selectedSlug;
  final ValueChanged<String?> onSelect;
  final VoidCallback onSeeAll;

  const TopBrandsBar({
    super.key,
    required this.brands,
    required this.selectedSlug,
    required this.onSelect,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    if (brands.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final goldColor = isDark ? AppColors.accentGold : const Color(0xFFD97706);
    final bgCard = isDark ? const Color(0xFF141D28) : Colors.white;
    final borderCard = isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            children: [
              Container(
                width: 3.5.w,
                height: 16.h,
                decoration: BoxDecoration(
                  color: goldColor,
                  borderRadius: BorderRadius.circular(2.r),
                  boxShadow: [
                    BoxShadow(
                      color: goldColor.withValues(alpha: 0.6),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  'showroom.brands'.trOr('الماركات والشركات'),
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              InkWell(
                onTap: () {
                  HapticFeedback.lightImpact();
                  onSeeAll();
                  AllBrandsSheet.show(
                    context,
                    brands: brands,
                    selectedSlug: selectedSlug,
                    onSelect: onSelect,
                  );
                },
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'showroom.see_all'.trOr('عرض الكل'),
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: textSecondary,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        isArabic
                            ? Icons.chevron_left_rounded
                            : Icons.chevron_right_rounded,
                        color: textSecondary,
                        size: 16.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 10.h),

        // Brands Squircle Carousel
        SizedBox(
          height: 106.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: brands.length,
            separatorBuilder: (context, index) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              final brand = brands[index];
              final isSelected = brand.slug == selectedSlug;

              final cardBg = isSelected
                  ? (isDark ? const Color(0xFF1B2433) : const Color(0xFFFFFBEB))
                  : bgCard;
              final cardBorder = isSelected ? goldColor : borderCard;

              return InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onSelect(brand.slug);
                },
                borderRadius: BorderRadius.circular(16.r),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  width: 90.w,
                  padding: EdgeInsets.symmetric(
                    horizontal: 6.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: cardBorder,
                      width: isSelected ? 1.5 : 1.0,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: goldColor.withValues(alpha: 0.35),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Brand Logo
                      Container(
                        width: 32.r,
                        height: 32.r,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : const Color(0xFFF1F5F9),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: brand.logo,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Center(
                            child: SizedBox(
                              width: 18.w,
                              height: 18.w,
                              child: LoadingIndicator(
                                size: 16.w,
                                color: isSelected
                                    ? (isDark ? AppColors.accentGold : AppColors.goldDark)
                                    : textSecondary,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Icon(
                            Icons.directions_car_rounded,
                            size: 16.sp,
                            color: textSecondary,
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        isArabic ? brand.name : brand.nameEn,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isSelected
                              ? (isDark ? Colors.white : const Color(0xFF0F172A))
                              : textPrimary,
                          fontSize: 10.5.sp,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w600,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 1.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? goldColor.withValues(alpha: 0.15)
                              : (isDark
                                  ? Colors.white.withValues(alpha: 0.05)
                                  : const Color(0xFFF1F5F9)),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          'showroom.models_count'.trOr(
                            '{} موديلات',
                            args: [brand.modelCount.toString()],
                          ),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: isSelected ? goldColor : textSecondary,
                            fontSize: 8.5.sp,
                            fontWeight: FontWeight.w500,
                          ),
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
    );
  }
}
