import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';

class MarketplacesPage extends StatelessWidget {
  const MarketplacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      (AppStrings.buySell.tr(), Icons.directions_car_rounded),
      (AppStrings.marketplaceParts.tr(), Icons.build_circle_outlined),
      (AppStrings.rental.tr(), Icons.key_rounded),
      (AppStrings.instructors.tr(), Icons.school_rounded),
    ];

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.marketplacesTitle.tr()),
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: AppColors.accentGold,
            labelColor: AppColors.accentGold,
            tabs: categories
                .map((cat) => Tab(text: cat.$1, icon: Icon(cat.$2, size: 18.sp)))
                .toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((cat) {
            return ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: 3,
              separatorBuilder: (_, _) => SizedBox(height: 12.h),
              itemBuilder: (context, index) => Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.goldSoftTint,
                    child: Icon(cat.$2, color: AppColors.accentGold),
                  ),
                  title: Text(
                    '${cat.$1} • #${index + 1}',
                    style: AppTextStyles.titleMedium,
                  ),
                  subtitle: const Text('New Cairo, Egypt'),
                  trailing: Text(
                    'EGP',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.accentGold,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

