import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/body_style_entity.dart';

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
                  color: AppColors.accentGold,
                  borderRadius: BorderRadius.circular(2.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accentGold.withValues(alpha: 0.6),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                'هياكل السيارات',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  HapticFeedback.lightImpact();
                  onSeeAll();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'عرض الكل',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: const Color(0xFF94A3B8),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(
                      Icons.chevron_left_rounded,
                      color: const Color(0xFF94A3B8),
                      size: 16.sp,
                    ),
                  ],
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
                    color: isSelected
                        ? const Color(0xFF1B2433)
                        : const Color(0xFF141D28),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.accentGold
                          : const Color(0xFF222F3E),
                      width: isSelected ? 1.5 : 1.0,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color:
                                  AppColors.accentGold.withValues(alpha: 0.35),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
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
                            child: Icon(
                              Icons.directions_car_outlined,
                              size: 26.sp,
                              color: isSelected
                                  ? AppColors.accentGold
                                  : const Color(0xFF94A3B8),
                            ),
                          ),
                          errorWidget: (context, url, error) => Icon(
                            Icons.directions_car_filled_rounded,
                            size: 26.sp,
                            color: isSelected
                                ? AppColors.accentGold
                                : const Color(0xFF94A3B8),
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        style.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isSelected ? Colors.white : Colors.white70,
                          fontSize: 11.5.sp,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w600,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        style.nameEn,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isSelected
                              ? AppColors.accentGold
                              : const Color(0xFF94A3B8),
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
