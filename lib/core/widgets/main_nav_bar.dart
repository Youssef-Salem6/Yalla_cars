import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../theme/text_styles.dart';
import '../utils/localization_extension.dart';

class MainNavBarItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const MainNavBarItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}

class MainNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const MainNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  List<MainNavBarItem> _getItems() => [
    MainNavBarItem(
      label: 'tabs.home'.trOr('الرئيسية'),
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    MainNavBarItem(
      label: 'tabs.my_car'.trOr('عربيتي'),
      icon: Icons.directions_car_outlined,
      activeIcon: Icons.directions_car_rounded,
    ),
    MainNavBarItem(
      label: 'tabs.discover'.trOr('اكتشف'),
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
    ),
    MainNavBarItem(
      label: 'tabs.services'.trOr('الخدمات'),
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
    ),
    MainNavBarItem(
      label: 'tabs.profile'.trOr('حسابي'),
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final items = _getItems();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.primaryNavy : AppColors.backgroundWhite,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = index == selectedIndex;

              return Expanded(
                child: InkWell(
                  onTap: () {
                    if (!isSelected) {
                      HapticFeedback.selectionClick();
                      onTabSelected(index);
                    }
                  },
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic,
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.accentGold.withValues(alpha: 0.16)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          isSelected ? item.activeIcon : item.icon,
                          size: 24.sp,
                          color: isSelected
                              ? AppColors.accentGold
                              : (isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        item.label,
                        style: AppTextStyles.labelSmall.copyWith(
                          fontSize: 10.sp,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected
                              ? AppColors.accentGold
                              : (isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

