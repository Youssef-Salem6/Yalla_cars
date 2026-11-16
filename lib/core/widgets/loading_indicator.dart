import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../theme/text_styles.dart';

/// Branded loading indicator with animated SVG car illustration or circular spinner.
class LoadingIndicator extends StatelessWidget {
  final String? message;
  final double? size;
  final Color? color;
  final bool useIllustration;

  const LoadingIndicator({
    super.key,
    this.message,
    this.size,
    this.color,
    this.useIllustration = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final indicatorColor =
        color ?? (isDark ? AppColors.accentGold : AppColors.primaryNavy);
    final illustrationSize = size ?? 140.w;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (useIllustration)
            SizedBox(
              width: illustrationSize,
              height: illustrationSize,
              child: SvgPicture.asset(
                AppAssets.loadingIllustration,
                fit: BoxFit.contain,
                placeholderBuilder: (_) => SizedBox(
                  width: 36.w,
                  height: 36.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 3.2,
                    valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
                  ),
                ),
              ),
            )
          else
            SizedBox(
              width: size ?? 36.w,
              height: size ?? 36.w,
              child: CircularProgressIndicator(
                strokeWidth: 3.2,
                valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
              ),
            ),
          if (message != null) ...[
            SizedBox(height: 12.h),
            Text(
              message ?? AppStrings.loading.tr(),
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
