import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';

/// Displays an embedded listing/booking/SOS reference banner inside a chat room.
class ChatContextCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? priceLabel;

  const ChatContextCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.priceLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12.w),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: AppColors.goldSoftTint,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: const Icon(
              Icons.directions_car_rounded,
              color: AppColors.accentGold,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.contextCard.tr(),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.accentGold,
                  ),
                ),
                Text(
                  title,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.backgroundWhite,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondaryDark,
                  ),
                ),
              ],
            ),
          ),
          if (priceLabel != null)
            Text(
              priceLabel!,
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.accentGold,
              ),
            ),
        ],
      ),
    );
  }
}

