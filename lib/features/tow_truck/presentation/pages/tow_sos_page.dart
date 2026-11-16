import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class TowSosPage extends StatelessWidget {
  const TowSosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.sosTitle.tr())),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.redSoftTint,
                borderRadius: BorderRadius.circular(18.r),
                border: Border.all(color: AppColors.emergencyRed),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.sos_rounded,
                        color: AppColors.emergencyRed,
                        size: 32.sp,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          AppStrings.sosTitle.tr(),
                          style: AppTextStyles.titleLarge.copyWith(
                            color: AppColors.emergencyRed,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    AppStrings.sosSubtitle.tr(),
                    style: AppTextStyles.bodyMedium,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Text(AppStrings.activeBids.tr(), style: AppTextStyles.titleMedium),
            SizedBox(height: 12.h),
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.goldSoftTint,
                  child: Icon(
                    Icons.local_shipping_rounded,
                    color: AppColors.accentGold,
                  ),
                ),
                title: const Text('Kareem Winch • 12 mins ETA'),
                subtitle: const Text('4.9 ★ • Ring Road / Maadi'),
                trailing: Text(
                  '650 ${AppStrings.egp.tr()}',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: AppColors.accentGold,
                  ),
                ),
              ),
            ),
            const Spacer(),
            CustomButton(
              label: AppStrings.requestNow.tr(),
              variant: CustomButtonVariant.emergencyRed,
              icon: Icons.sos_rounded,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

