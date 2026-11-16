import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class MyGaragePage extends StatelessWidget {
  const MyGaragePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.garageTitle.tr())),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Container(
            padding: EdgeInsets.all(18.w),
            decoration: BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hyundai Tucson 2024',
                        style: AppTextStyles.titleLarge.copyWith(
                          color: AppColors.backgroundWhite,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '${AppStrings.carHealth.tr()}: 92%',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.successGreen,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 26.r,
                  backgroundColor: AppColors.goldSoftTint,
                  child: const Icon(
                    Icons.verified_rounded,
                    color: AppColors.accentGold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: Text(AppStrings.reminders.tr()),
              subtitle: const Text('Oil Change due in 1,200 km'),
            ),
          ),
          SizedBox(height: 10.h),
          Card(
            child: ListTile(
              leading: const Icon(Icons.auto_fix_high_rounded),
              title: Text(AppStrings.smartTools.tr()),
              subtitle: const Text('Traffic Plate Lookup • Fuel Cost Estimator'),
            ),
          ),
          SizedBox(height: 20.h),
          CustomButton(
            label: AppStrings.garageAiDoctor.tr(),
            icon: Icons.medical_services_outlined,
            variant: CustomButtonVariant.primaryGold,
            onPressed: () => context.push(RouteNames.aiDoctor),
          ),
        ],
      ),
    );
  }
}

