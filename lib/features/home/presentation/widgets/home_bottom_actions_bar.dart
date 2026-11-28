import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';

class HomeBottomActionsBar extends StatelessWidget {
  const HomeBottomActionsBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final actions = [
      _BottomActionItem(
        icon: Icons.directions_car_filled_rounded,
        labelAr: 'سيارات جديدة',
        labelEn: 'New Cars',
        onTap: () {
          HapticFeedback.lightImpact();
          context.go(RouteNames.showroom);
        },
      ),
      _BottomActionItem(
        icon: Icons.directions_car_outlined,
        labelAr: 'مستعملة',
        labelEn: 'Used Cars',
        onTap: () {
          HapticFeedback.lightImpact();
          context.go(RouteNames.showroom);
        },
      ),
      _BottomActionItem(
        icon: Icons.vpn_key_rounded,
        labelAr: 'إيجار سيارات',
        labelEn: 'Rent a Car',
        onTap: () {
          HapticFeedback.lightImpact();
          context.push(RouteNames.map);
        },
      ),
      _BottomActionItem(
        icon: Icons.local_offer_outlined,
        labelAr: 'بيع سيارتك',
        labelEn: 'Sell Your Car',
        onTap: () {
          HapticFeedback.lightImpact();
          context.push(RouteNames.marketplaces);
        },
      ),
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 9.h),
      decoration: BoxDecoration(
        gradient: isDark
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF162233), Color(0xFF0E1622)],
              )
            : null,
        color: isDark ? null : Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: isDark
              ? const Color(0xFF2B3D54).withValues(alpha: 0.85)
              : const Color(0xFFE2E8F0),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: isDark ? 0.50 : 0.08,
            ),
            blurRadius: 24,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: actions.map((item) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              child: _buildActionButton(context, item, isDark),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    _BottomActionItem item,
    bool isDark,
  ) {
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';
    final label = isArabic ? item.labelAr : item.labelEn;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(15.r),
        splashColor: AppColors.accentGold.withValues(alpha: 0.18),
        highlightColor: AppColors.accentGold.withValues(alpha: 0.08),
        child: Ink(
          padding: EdgeInsets.symmetric(vertical: 9.h, horizontal: 2.w),
          decoration: BoxDecoration(
            gradient: isDark
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF1E2D40), Color(0xFF141F2E)],
                  )
                : null,
            color: isDark ? null : const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(
              color: isDark
                  ? const Color(0xFF30455E).withValues(alpha: 0.75)
                  : const Color(0xFFE2E8F0),
              width: 0.9,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                size: 22.sp,
                color: isDark ? Colors.white : AppColors.primaryNavy,
              ),
              SizedBox(height: 4.h),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.95)
                      : AppColors.primaryNavy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomActionItem {
  final IconData icon;
  final String labelAr;
  final String labelEn;
  final VoidCallback onTap;

  const _BottomActionItem({
    required this.icon,
    required this.labelAr,
    required this.labelEn,
    required this.onTap,
  });
}
