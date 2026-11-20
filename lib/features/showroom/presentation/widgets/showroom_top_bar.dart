import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class ShowroomTopBar extends StatefulWidget {
  final int totalCarsCount;
  final String searchQuery;
  final bool hasActiveFilter;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onFilterTap;
  final VoidCallback onClearFilters;

  const ShowroomTopBar({
    super.key,
    required this.totalCarsCount,
    required this.searchQuery,
    required this.hasActiveFilter,
    required this.onSearchChanged,
    required this.onFilterTap,
    required this.onClearFilters,
  });

  @override
  State<ShowroomTopBar> createState() => _ShowroomTopBarState();
}

class _ShowroomTopBarState extends State<ShowroomTopBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.searchQuery);
  }

  @override
  void didUpdateWidget(covariant ShowroomTopBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchQuery != widget.searchQuery &&
        _controller.text != widget.searchQuery) {
      _controller.text = widget.searchQuery;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Status Header Pill (معرض السيارات • 240+ سيارة متاحة)
        Row(
          children: [
            Container(
              width: 8.r,
              height: 8.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentGold,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accentGold.withValues(alpha: 0.8),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6.w,
                runSpacing: 4.h,
                children: [
                  Text(
                    'معرض السيارات',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 7.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentGold.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: AppColors.accentGold.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      '${widget.totalCarsCount}+ سيارة متاحة',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: AppColors.accentGold,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.hasActiveFilter)
              InkWell(
                onTap: () {
                  HapticFeedback.lightImpact();
                  _controller.clear();
                  widget.onClearFilters();
                },
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.refresh_rounded,
                        size: 14.sp,
                        color: AppColors.accentGold,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        'إعادة ضبط',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: AppColors.accentGold,
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),

        SizedBox(height: 12.h),

        // 2. Search Field & Quick Filter Button
        Row(
          children: [
            // Search Input
            Expanded(
              child: Container(
                height: 46.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF141D28),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: const Color(0xFF222F3E),
                    width: 1.0,
                  ),
                ),
                child: TextField(
                  controller: _controller,
                  onChanged: widget.onSearchChanged,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Colors.white,
                    fontSize: 12.5.sp,
                  ),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'ابحث بالماركة، الموديل، أو الفئة... 🔍',
                    hintStyle: TextStyle(
                      fontFamily: 'Cairo',
                      color: const Color(0xFF94A3B8),
                      fontSize: 11.5.sp,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: Color(0xFF94A3B8),
                      size: 20,
                    ),
                    suffixIcon: _controller.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: Color(0xFF94A3B8),
                              size: 18,
                            ),
                            onPressed: () {
                              _controller.clear();
                              widget.onSearchChanged('');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                  ),
                ),
              ),
            ),

            SizedBox(width: 10.w),

            // Quick Filter Button
            InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                widget.onFilterTap();
              },
              borderRadius: BorderRadius.circular(14.r),
              child: Container(
                width: 46.h,
                height: 46.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF141D28),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: widget.hasActiveFilter
                        ? AppColors.accentGold
                        : const Color(0xFF222F3E),
                    width: widget.hasActiveFilter ? 1.5 : 1.0,
                  ),
                  boxShadow: widget.hasActiveFilter
                      ? [
                          BoxShadow(
                            color: AppColors.accentGold.withValues(alpha: 0.35),
                            blurRadius: 10,
                            spreadRadius: 1,
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  Icons.tune_rounded,
                  color: widget.hasActiveFilter
                      ? AppColors.accentGold
                      : const Color(0xFF94A3B8),
                  size: 20.sp,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
