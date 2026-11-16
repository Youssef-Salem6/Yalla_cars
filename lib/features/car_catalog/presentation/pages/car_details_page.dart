import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class CarDetailsPage extends StatelessWidget {
  final String carId;

  const CarDetailsPage({super.key, required this.carId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${AppStrings.deepSpecs.tr()} ($carId)')),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.deepSpecs.tr(), style: AppTextStyles.headlineMedium),
            SizedBox(height: 12.h),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: const Column(
                  children: [
                    ListTile(title: Text('Powertrain'), trailing: Text('204 HP')),
                    Divider(height: 1),
                    ListTile(title: Text('Torque'), trailing: Text('310 Nm')),
                    Divider(height: 1),
                    ListTile(title: Text('Transmission'), trailing: Text('Automatic')),
                  ],
                ),
              ),
            ),
            const Spacer(),
            CustomButton(
              label: AppStrings.view3d.tr(),
              icon: Icons.view_in_ar_rounded,
              onPressed: () => context.push(RouteNames.carViewer3dPath(carId)),
            ),
          ],
        ),
      ),
    );
  }
}

