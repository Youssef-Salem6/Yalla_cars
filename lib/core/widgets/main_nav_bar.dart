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
      label: 'tabs.showroom'.trOr('المعرض'),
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
      icon: Icons.grid_view_rounded,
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
    final navBgColor = isDark ? const Color(0xFF0C131D) : AppColors.backgroundWhite;
    final navBorderColor = isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.borderLight;
    final activeGold = isDark ? const Color(0xFFFF9E0B) : const Color(0xFFD97706);

    return Container(
      decoration: BoxDecoration(
        color: navBgColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.50 : 0.08),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        child: Container(
          decoration: BoxDecoration(
            color: navBgColor,
            border: Border(
              top: BorderSide(
                color: navBorderColor,
                width: 1.0,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 66.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(items.length, (index) {
                  final item = items[index];
                  final isSelected = index == selectedIndex;

                  return Expanded(
                    child: Material(
                      color: Colors.transparent,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // 1. Top Glowing Accent Line
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOutCubic,
                              height: 2.5,
                              width: isSelected ? 36.0 : 0.0,
                              decoration: BoxDecoration(
                                color: isSelected ? activeGold : Colors.transparent,
                                borderRadius: BorderRadius.circular(2.0),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: activeGold.withValues(alpha: 0.90),
                                          blurRadius: 8,
                                          spreadRadius: 1.0,
                                        ),
                                      ]
                                    : null,
                              ),
                            ),

                            // 2. Center Icon with Ambient Glow / Blur Aura
                            SizedBox(
                              width: 44.0,
                              height: 38.0,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Glowing Blur Halo
                                  AnimatedOpacity(
                                    opacity: isSelected ? 1.0 : 0.0,
                                    duration: const Duration(milliseconds: 250),
                                    curve: Curves.easeOutCubic,
                                    child: Container(
                                      width: 40.0,
                                      height: 40.0,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: RadialGradient(
                                          colors: [
                                            activeGold.withValues(alpha: isDark ? 0.45 : 0.28),
                                            activeGold.withValues(alpha: isDark ? 0.22 : 0.12),
                                            activeGold.withValues(alpha: 0.03),
                                            Colors.transparent,
                                          ],
                                          stops: const [0.0, 0.45, 0.75, 1.0],
                                        ),
                                        boxShadow: isDark
                                            ? [
                                                BoxShadow(
                                                  color: activeGold.withValues(alpha: 0.38),
                                                  blurRadius: 20,
                                                  spreadRadius: 2,
                                                ),
                                                BoxShadow(
                                                  color: activeGold.withValues(alpha: 0.22),
                                                  blurRadius: 10,
                                                  spreadRadius: 1,
                                                ),
                                              ]
                                            : [
                                                BoxShadow(
                                                  color: activeGold.withValues(alpha: 0.18),
                                                  blurRadius: 12,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                      ),
                                    ),
                                  ),

                                  // Foreground Icon
                                  Icon(
                                    isSelected ? item.activeIcon : item.icon,
                                    size: 24.0,
                                    color: isSelected
                                        ? activeGold
                                        : (isDark
                                            ? Colors.white.withValues(alpha: 0.72)
                                            : AppColors.textSecondaryLight),
                                  ),
                                ],
                              ),
                            ),

                            // 3. Label Text
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6.0),
                              child: Text(
                                item.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelSmall.copyWith(
                                  fontFamily: 'Cairo',
                                  fontSize: 10.5,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                  color: isSelected
                                      ? (isDark ? Colors.white : AppColors.primaryNavy)
                                      : (isDark
                                          ? Colors.white.withValues(alpha: 0.70)
                                          : AppColors.textSecondaryLight),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
