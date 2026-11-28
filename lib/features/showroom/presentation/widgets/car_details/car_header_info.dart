import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/localization_extension.dart';
import '../../../domain/entities/model_detail_entity.dart';
import '../../../domain/entities/trim_detail_entity.dart';

class CarHeaderInfo extends StatelessWidget {
  final ModelDetailEntity model;
  final TrimDetailEntity? trim;

  const CarHeaderInfo({
    super.key,
    required this.model,
    this.trim,
  });

  String _formatCurrency(String rawAmount) {
    final numVal = int.tryParse(rawAmount.replaceAll(',', ''));
    if (numVal == null) return rawAmount;
    final str = numVal.toString();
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final brandName = model.brandName.isNotEmpty ? model.brandName : 'YallaCars';
    final modelName = model.name.isNotEmpty ? model.name : 'Model';
    final currentTrimName = trim?.name ?? model.defaultTrimSlug;
    final rawPrice = trim?.priceAmount ?? '0';
    final formattedPrice = _formatCurrency(rawPrice);
    final currency = isArabic ? 'ج.م' : 'EGP';

    final previousPriceRaw = trim?.pricePreviousAmount;
    final formattedPreviousPrice = previousPriceRaw != null ? _formatCurrency(previousPriceRaw) : null;

    final bodyStyleLabel = isArabic
        ? (model.bodyStyle.toLowerCase() == 'sedan'
            ? 'سيدان'
            : model.bodyStyle.toLowerCase() == 'suv'
                ? 'دفع رباعي'
                : model.bodyStyle.toLowerCase() == 'coupe'
                    ? 'كوبيه'
                    : model.bodyStyle)
        : model.bodyStyle.toUpperCase();

    final segmentLabel = isArabic
        ? (model.segment.toLowerCase() == 'compact'
            ? 'فئة مدمجة'
            : model.segment.toLowerCase() == 'luxury'
                ? 'فاخرة'
                : model.segment)
        : model.segment.toUpperCase();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Tags: Brand Badge + Body Style + Segment
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Brand Tag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withValues(alpha: isDark ? 0.15 : 0.12),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.accentGold.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_rounded,
                      size: 13.sp,
                      color: AppColors.accentGold,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      brandName.toUpperCase(),
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: AppColors.accentGold,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),

              // Body Style Tag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  bodyStyleLabel,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569),
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 8.w),

              // Segment Tag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  segmentLabel,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569),
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          // 2. Main Vehicle Title & Trim Subtitle
          Text(
            '$brandName $modelName',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 24.sp,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : AppColors.primaryNavy,
              height: 1.2,
            ),
          ),
          if (currentTrimName.isNotEmpty) ...[
            SizedBox(height: 2.h),
            Text(
              trim?.description.isNotEmpty == true
                  ? trim!.description
                  : '$currentTrimName • موديل ${trim?.year ?? 2024}',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12.sp,
                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],

          SizedBox(height: 14.h),

          // 3. Luxury Price Presentation Box
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [
                        const Color(0xFF1B2636),
                        const Color(0xFF141D28),
                      ]
                    : [
                        const Color(0xFFFFFBEB),
                        const Color(0xFFFEF3C7),
                      ],
              ),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.accentGold.withValues(alpha: isDark ? 0.45 : 0.6),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentGold.withValues(alpha: isDark ? 0.15 : 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6.w,
                        runSpacing: 4.h,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.accentGold,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              'MSRP كاش',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: AppColors.primaryNavy,
                                fontSize: 9.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            isArabic ? 'السعر الرسمي التقديري' : 'Official Estimated Price',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 11.sp,
                              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6.w,
                        runSpacing: 4.h,
                        children: [
                          Text(
                            formattedPrice,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w900,
                              color: isDark ? AppColors.accentGold : const Color(0xFFB45309),
                            ),
                          ),
                          Text(
                            currency,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white70 : AppColors.primaryNavy,
                            ),
                          ),
                          if (formattedPreviousPrice != null) ...[
                            Text(
                              '$formattedPreviousPrice $currency',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13.sp,
                                color: isDark ? Colors.white38 : Colors.black38,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Instant Delivery Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.successGreen.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.successGreen.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.successGreen,
                        size: 14.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        isArabic ? 'استلام فوري' : 'In Stock',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: AppColors.successGreen,
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
