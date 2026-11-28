import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/loading_indicator.dart';
import '../../../domain/entities/model_detail_entity.dart';

class CarYearTrimSelector extends StatelessWidget {
  final List<ModelYearEntity> years;
  final int selectedYear;
  final String selectedTrimSlug;
  final bool isTrimLoading;
  final ValueChanged<int> onYearSelected;
  final ValueChanged<String> onTrimSelected;

  const CarYearTrimSelector({
    super.key,
    required this.years,
    required this.selectedYear,
    required this.selectedTrimSlug,
    required this.isTrimLoading,
    required this.onYearSelected,
    required this.onTrimSelected,
  });

  String _formatNumber(String raw) {
    final parsed = int.tryParse(raw.replaceAll(',', ''));
    if (parsed == null) return raw;
    final str = parsed.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      count++;
      if (count % 3 == 0 && i != 0) {
        buffer.write(',');
      }
    }
    return buffer.toString().split('').reversed.join();
  }

  @override
  Widget build(BuildContext context) {
    if (years.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final currentYearObj = years.firstWhere(
      (y) => y.year == selectedYear,
      orElse: () => years.first,
    );
    final trims = currentYearObj.trims;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Year Selector (if more than 1 year)
          if (years.length > 1) ...[
            Text(
              isArabic ? 'سنة الصنع والموديل' : 'Model Year',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.primaryNavy,
              ),
            ),
            SizedBox(height: 8.h),
            SizedBox(
              height: 38.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: years.length,
                separatorBuilder: (_, _) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  final y = years[index];
                  final isSelected = y.year == selectedYear;
                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onYearSelected(y.year);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.accentGold
                            : (isDark ? const Color(0xFF1B2636) : const Color(0xFFF1F5F9)),
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.accentGold
                              : (isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1)),
                        ),
                      ),
                      child: Text(
                        '${y.year}',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? AppColors.primaryNavy
                              : (isDark ? Colors.white70 : AppColors.textPrimaryLight),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16.h),
          ],

          // 2. Trims Selector
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isArabic ? 'الفئات والتجهيزات المتاحة' : 'Available Trims',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.primaryNavy,
                ),
              ),
              if (isTrimLoading)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: SizedBox(
                    width: 18.w,
                    height: 18.w,
                    child: const LoadingIndicator(
                      size: 16,
                      color: AppColors.accentGold,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 10.h),

          // Horizontal Trims List
          SizedBox(
            height: 82.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: trims.length,
              separatorBuilder: (_, _) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                final trimItem = trims[index];
                final isSelected = trimItem.slug == selectedTrimSlug ||
                    (selectedTrimSlug.isEmpty && index == 0);

                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onTrimSelected(trimItem.slug);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 160.w,
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(
                              colors: isDark
                                  ? const [Color(0xFF263345), Color(0xFF1B2636)]
                                  : const [Color(0xFFFEF3C7), Color(0xFFFFFBEB)],
                            )
                          : null,
                      color: isSelected
                          ? null
                          : (isDark ? const Color(0xFF141D28) : Colors.white),
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.accentGold
                            : (isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0)),
                        width: isSelected ? 1.5 : 1.0,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.accentGold.withValues(alpha: 0.25),
                                blurRadius: 10,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              size: 14.sp,
                              color: isSelected
                                  ? AppColors.accentGold
                                  : (isDark ? Colors.white38 : Colors.black38),
                            ),
                            SizedBox(width: 6.w),
                            Expanded(
                              child: Text(
                                trimItem.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? (isDark ? Colors.white : AppColors.primaryNavy)
                                      : (isDark ? Colors.white70 : AppColors.textPrimaryLight),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${_formatNumber(trimItem.msrp)} ${trimItem.currency}',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? (isDark ? AppColors.accentGold : const Color(0xFFB45309))
                                : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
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
