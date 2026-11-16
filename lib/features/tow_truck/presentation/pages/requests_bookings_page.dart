import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

/// Tab 4 (/requests): Combined Bookings & Emergency SOS Hub.
class RequestsBookingsPage extends StatelessWidget {
  const RequestsBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.requestsTitle.tr()),
          bottom: TabBar(
            indicatorColor: AppColors.accentGold,
            labelColor: AppColors.accentGold,
            tabs: [
              Tab(text: AppStrings.bookings.tr()),
              Tab(text: AppStrings.sosHistory.tr()),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.greenSoftTint,
                      child: Icon(
                        Icons.car_repair_rounded,
                        color: AppColors.successGreen,
                      ),
                    ),
                    title: Text(
                      '60,000 KM Service Inspection',
                      style: AppTextStyles.titleMedium,
                    ),
                    subtitle: const Text('AutoTech Workshop • Nasr City'),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  CustomButton(
                    label: AppStrings.requestNow.tr(),
                    variant: CustomButtonVariant.emergencyRed,
                    icon: Icons.sos_rounded,
                    onPressed: () => context.push(RouteNames.towTruckSos),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

