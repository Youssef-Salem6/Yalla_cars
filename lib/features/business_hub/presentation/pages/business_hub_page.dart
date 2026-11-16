import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';

class BusinessHubPage extends StatelessWidget {
  const BusinessHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.businessHubTitle.tr())),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Container(
            padding: EdgeInsets.all(18.w),
            decoration: BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.businessHubTitle.tr(),
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.accentGold,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Branches • Staff RBAC • Live Service Orders',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.backgroundWhite,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Card(
            child: ListTile(
              leading: const Icon(Icons.store_mall_directory_rounded),
              title: Text(AppStrings.branches.tr()),
              subtitle: const Text('Nasr City Main Branch • Sheikh Zayed'),
              trailing: const Chip(label: Text('2 Active')),
            ),
          ),
          SizedBox(height: 10.h),
          Card(
            child: ListTile(
              leading: const Icon(Icons.admin_panel_settings_rounded),
              title: Text(AppStrings.staffRoles.tr()),
              subtitle: const Text('Owner • Branch Manager • Technicians'),
            ),
          ),
          SizedBox(height: 10.h),
          Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long_rounded),
              title: Text(AppStrings.orders.tr()),
              subtitle: const Text('Live workshop & spare parts orders'),
            ),
          ),
        ],
      ),
    );
  }
}

