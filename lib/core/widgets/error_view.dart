import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../theme/text_styles.dart';
import 'custom_button.dart';

/// Reusable error and recovery state view across YallaCars screens.
/// Displays the branded SVG error illustration for network/API failures.
class ErrorView extends StatelessWidget {
  final String message;
  final String? title;
  final VoidCallback? onRetry;
  final String? svgPath;
  final IconData? icon;
  final String? retryLabel;
  final double? illustrationSize;

  const ErrorView({
    super.key,
    required this.message,
    this.title,
    this.onRetry,
    this.svgPath,
    this.icon,
    this.retryLabel,
    this.illustrationSize,
  });

  @override
  Widget build(BuildContext context) {
    final size = illustrationSize ?? 150.w;
    final effectiveSvg = svgPath ?? AppAssets.errorIllustration;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Branded Animated SVG Illustration with graceful fallback
            SizedBox(
              width: size,
              height: size,
              child: SvgPicture.asset(
                effectiveSvg,
                fit: BoxFit.contain,
                placeholderBuilder: (_) => Container(
                  width: 68.w,
                  height: 68.w,
                  decoration: const BoxDecoration(
                    color: AppColors.redSoftTint,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon ?? Icons.wifi_off_rounded,
                    color: AppColors.emergencyRed,
                    size: 34.sp,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            if (title != null) ...[
              Text(
                title!,
                style: AppTextStyles.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
            ],
            Text(
              message,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondaryLight,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: 24.h),
              SizedBox(
                width: 190.w,
                child: CustomButton(
                  label: retryLabel ?? AppStrings.retry.tr(),
                  onPressed: onRetry,
                  variant: CustomButtonVariant.primaryGold,
                  icon: Icons.refresh_rounded,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
