import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../theme/text_styles.dart';
import 'loading_indicator.dart';

enum CustomButtonVariant {
  primaryGold,
  primaryNavy,
  emergencyRed,
  outlined,
}

/// Standardized 52dp height CTA button across YallaCars.
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final CustomButtonVariant variant;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final double? height;
  final double? borderRadius;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = CustomButtonVariant.primaryGold,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? 52.h;
    final radius = borderRadius ?? 14.r;
    final isDisabled = onPressed == null || isLoading;

    final (bgColor, fgColor, borderSide) = _resolveColors(context);

    final child = isLoading
        ? Center(
            child: SizedBox(
              width: 32.h,
              height: 32.h,
              child: LoadingIndicator(
                size: 28.h,
                color: fgColor,
              ),
            ),
          )
        : Row(
            mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20.sp, color: fgColor),
                SizedBox(width: 8.w),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelLarge.copyWith(color: fgColor),
                ),
              ),
            ],
          );

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: effectiveHeight,
      child: variant == CustomButtonVariant.outlined
          ? OutlinedButton(
              onPressed: isDisabled ? null : onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: fgColor,
                side: borderSide,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
              child: child,
            )
          : ElevatedButton(
              onPressed: isDisabled ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: bgColor,
                foregroundColor: fgColor,
                disabledBackgroundColor: bgColor.withValues(alpha: 0.55),
                disabledForegroundColor: fgColor.withValues(alpha: 0.7),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
              child: child,
            ),
    );
  }

  (Color, Color, BorderSide) _resolveColors(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (variant) {
      CustomButtonVariant.primaryGold => (
          AppColors.accentGold,
          AppColors.primaryNavy,
          BorderSide.none,
        ),
      CustomButtonVariant.primaryNavy => (
          isDark ? AppColors.navyLight : AppColors.primaryNavy,
          AppColors.backgroundWhite,
          BorderSide.none,
        ),
      CustomButtonVariant.emergencyRed => (
          AppColors.emergencyRed,
          AppColors.backgroundWhite,
          BorderSide.none,
        ),
      CustomButtonVariant.outlined => (
          Colors.transparent,
          isDark ? AppColors.accentGold : AppColors.primaryNavy,
          BorderSide(
            color: isDark ? AppColors.accentGold : AppColors.primaryNavy,
            width: 1.5,
          ),
        ),
    };
  }
}

