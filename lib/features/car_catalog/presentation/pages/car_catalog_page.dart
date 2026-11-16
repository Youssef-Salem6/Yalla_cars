import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class CarCatalogPage extends StatelessWidget {
  const CarCatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.catalogTitle.tr())),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: 3,
        separatorBuilder: (_, _) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final carId = 'car-${index + 1}';
          return Card(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 56.w,
                        height: 56.w,
                        decoration: BoxDecoration(
                          color: AppColors.goldSoftTint,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: const Icon(
                          Icons.directions_car_filled_rounded,
                          color: AppColors.accentGold,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BYD Seal / Model 2026 #$carId',
                              style: AppTextStyles.titleMedium,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              '1,850,000 ${AppStrings.egp.tr()}',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.accentGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: AppStrings.deepSpecs.tr(),
                          variant: CustomButtonVariant.outlined,
                          onPressed: () =>
                              context.push(RouteNames.carDetailsPath(carId)),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: CustomButton(
                          label: AppStrings.view3d.tr(),
                          variant: CustomButtonVariant.primaryGold,
                          icon: Icons.view_in_ar_rounded,
                          onPressed: () =>
                              context.push(RouteNames.carViewer3dPath(carId)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

