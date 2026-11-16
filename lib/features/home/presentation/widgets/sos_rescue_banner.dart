import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';

class SosRescueBanner extends StatefulWidget {
  final VoidCallback? onSosPressed;

  const SosRescueBanner({
    super.key,
    this.onSosPressed,
  });

  @override
  State<SosRescueBanner> createState() => _SosRescueBannerState();
}

class _SosRescueBannerState extends State<SosRescueBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.14).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.primaryNavy : const Color(0xFFFFF6F6),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: AppColors.emergencyRed,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.emergencyRed.withValues(alpha: isDark ? 0.22 : 0.10),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Animated Pulsing SOS Beacon
              ScaleTransition(
                scale: _pulseAnimation,
                child: Container(
                  width: 44.w,
                  height: 44.w,
                  decoration: BoxDecoration(
                    color: AppColors.emergencyRed
                        .withValues(alpha: isDark ? 0.2 : 0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.emergencyRed,
                      width: 2,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.emergency_rounded,
                      color: AppColors.emergencyRed,
                      size: 26,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),

              // Headline & ETA
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'home.sos_headline'.trOr('عطلان على الطريق؟ اطلب ونش إنقاذ فوري 🚨'),
                      style: AppTextStyles.titleMedium.copyWith(
                        color: isDark
                            ? AppColors.backgroundWhite
                            : AppColors.textPrimaryLight,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'home.sos_subheadline'.trOr('أقرب ونش يصلك خلال دقائق مع تتبع مباشر وعروض أسعار فورية'),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          // Gold CTA Button (#F5B400)
          SizedBox(
            width: double.infinity,
            height: 46.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGold,
                foregroundColor: AppColors.primaryNavy,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
              onPressed: () {
                HapticFeedback.heavyImpact();
                if (widget.onSosPressed != null) {
                  widget.onSosPressed!();
                } else {
                  context.push(RouteNames.towTruckSos);
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      'home.sos_button'.trOr('طلب ونش الآن (SOS) ⚡'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.primaryNavy,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  const Icon(
                    Icons.arrow_back_rounded, // in RTL this points left/forward
                    size: 18,
                    color: AppColors.primaryNavy,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
