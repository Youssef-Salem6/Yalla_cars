import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/brand_entity.dart';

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
                'الماركات والشركات',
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
                      // Brand Logo
                      Container(
                        width: 32.r,
                        height: 32.r,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.06),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: brand.logo,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Center(
                            child: Icon(
                              Icons.directions_car_rounded,
                              size: 16.sp,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                          errorWidget: (context, url, error) => Icon(
                            Icons.directions_car_rounded,
                            size: 16.sp,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        brand.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isSelected ? Colors.white : Colors.white70,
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
                              ? AppColors.accentGold.withValues(alpha: 0.15)
                              : Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          '${brand.modelCount} موديلات',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: isSelected
                                ? AppColors.accentGold
                                : const Color(0xFF94A3B8),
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
