import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/entities/body_style_entity.dart';
import 'all_body_styles_sheet.dart';

class BodyStylesCarousel extends StatelessWidget {
  final List<BodyStyleEntity> bodyStyles;
  final String? selectedSlug;
  final ValueChanged<String?> onSelect;
  final VoidCallback onSeeAll;

  const BodyStylesCarousel({
    super.key,
    required this.bodyStyles,
    required this.selectedSlug,
    required this.onSelect,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    if (bodyStyles.isEmpty) return const SizedBox.shrink();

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
                  'showroom.body_styles'.trOr('هياكل السيارات'),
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
                  AllBodyStylesSheet.show(
                    context,
                    bodyStyles: bodyStyles,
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

        // Carousel Horizontal List
        SizedBox(
          height: 92.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: bodyStyles.length,
            separatorBuilder: (context, index) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              final style = bodyStyles[index];
              final isSelected = style.slug == selectedSlug;

              final cardBg = isSelected
                  ? (isDark ? const Color(0xFF1B2433) : const Color(0xFFFFFBEB))
                  : bgCard;
              final cardBorder = isSelected ? goldColor : borderCard;

              return InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onSelect(style.slug);
                },
                borderRadius: BorderRadius.circular(16.r),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  width: 114.w,
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 8.h,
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
                      // Car Silhouette image / icon
                      SizedBox(
                        height: 36.h,
                        child: CachedNetworkImage(
                          imageUrl: style.image,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Center(
                            child: SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: LoadingIndicator(
                                size: 20.w,
                                color: isSelected ? goldColor : textSecondary,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Icon(
                            Icons.directions_car_filled_rounded,
                            size: 26.sp,
                            color: isSelected ? goldColor : textSecondary,
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        isArabic ? style.name : style.nameEn,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isSelected
                              ? (isDark ? Colors.white : const Color(0xFF0F172A))
                              : textPrimary,
                          fontSize: 11.5.sp,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w600,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        isArabic ? style.nameEn : style.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isSelected ? goldColor : textSecondary,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          height: 1.1,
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
