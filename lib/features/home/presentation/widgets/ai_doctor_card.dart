import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';

class AiDoctorCard extends StatelessWidget {
  final VoidCallback? onCameraTap;
  final VoidCallback? onVoiceTap;
  final VoidCallback? onCardTap;

  const AiDoctorCard({
    super.key,
    this.onCameraTap,
    this.onVoiceTap,
    this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? const [
                  Color(0xFF101720),
                  Color(0xFF162536),
                ]
              : const [
                  Color(0xFFF0FDF4),
                  Color(0xFFE8FDF0),
                ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: AppColors.successGreen.withValues(alpha: isDark ? 0.7 : 0.8),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.successGreen
                .withValues(alpha: isDark ? 0.15 : 0.10),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: AppColors.successGreen
                      .withValues(alpha: isDark ? 0.2 : 0.14),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.successGreen,
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.psychology_alt_rounded,
                  color: AppColors.successGreen,
                  size: 26,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'home.ai_doctor_title'.trOr('دكتور الأعطال الذكي'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.titleMedium.copyWith(
                              color: isDark
                                  ? AppColors.backgroundWhite
                                  : AppColors.textPrimaryLight,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accentGold,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            'AI',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primaryNavy,
                              fontWeight: FontWeight.bold,
                              fontSize: 9.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'home.ai_doctor_desc'.trOr('سامع صوت غريب أو لمبة نورت؟ شخّص العطل فوراً'),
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

          SizedBox(height: 16.h),

          // Two Quick Action Buttons: Camera & Voice
          Row(
            children: [
              // Camera Diagnosis Button
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: isDark
                          ? AppColors.accentGold.withValues(alpha: 0.8)
                          : const Color(0xFFD99B00),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    foregroundColor: isDark
                        ? AppColors.accentGold
                        : const Color(0xFFB47D00),
                    backgroundColor: AppColors.accentGold
                        .withValues(alpha: isDark ? 0.08 : 0.12),
                  ),
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    if (onCameraTap != null) {
                      onCameraTap!();
                    } else {
                      context.push(RouteNames.aiDoctor);
                    }
                  },
                  icon: const Icon(Icons.camera_alt_rounded, size: 18),
                  label: Text(
                    'home.ai_camera'.trOr('تصوير العطل 📷'),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark
                          ? AppColors.accentGold
                          : const Color(0xFFB47D00),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),

              // Voice Diagnosis Button
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: isDark
                          ? AppColors.successGreen.withValues(alpha: 0.8)
                          : const Color(0xFF059669),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    foregroundColor: isDark
                        ? AppColors.successGreen
                        : const Color(0xFF047857),
                    backgroundColor: AppColors.successGreen
                        .withValues(alpha: isDark ? 0.08 : 0.12),
                  ),
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    if (onVoiceTap != null) {
                      onVoiceTap!();
                    } else {
                      context.push(RouteNames.aiDoctor);
                    }
                  },
                  icon: const Icon(Icons.mic_rounded, size: 18),
                  label: Text(
                    'home.ai_voice'.trOr('تسجيل الصوت 🎙️'),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark
                          ? AppColors.successGreen
                          : const Color(0xFF047857),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

