import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';

class CarStickyBottomBar extends StatelessWidget {
  final String price;
  final String currency;
  final VoidCallback onBookTestDrive;
  final VoidCallback onContactDealer;

  const CarStickyBottomBar({
    super.key,
    required this.price,
    required this.currency,
    required this.onBookTestDrive,
    required this.onContactDealer,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F1722) : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0),
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // 1. Price Column
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? 'السعر النقدي كاش' : 'Cash Price',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 10.5.sp,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      _formatNumber(price),
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w900,
                        color: isDark ? AppColors.accentGold : const Color(0xFFB45309),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      currency,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white70 : AppColors.primaryNavy,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(width: 14.w),

            // 2. Contact Dealer Icon Button
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.lightImpact();
                  onContactDealer();
                },
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 46.w,
                  height: 46.w,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
                    ),
                  ),
                  child: Icon(
                    Icons.chat_bubble_outline_rounded,
                    color: isDark ? AppColors.accentGold : AppColors.primaryNavy,
                    size: 20.sp,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),

            // 3. Primary Book Test Drive Button
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    onBookTestDrive();
                  },
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    height: 46.h,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF5B400), Color(0xFFD97706)],
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accentGold.withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.speed_rounded,
                              size: 18.sp,
                              color: AppColors.primaryNavy,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              isArabic ? 'احجز تجربة قيادة' : 'Book Test Drive',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryNavy,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
