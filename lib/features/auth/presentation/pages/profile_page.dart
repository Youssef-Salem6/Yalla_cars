import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/custom_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final currentLocale = context.locale;

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.profileTitle.tr())),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28.r,
                  backgroundColor: AppColors.accentGold,
                  child: Icon(
                    Icons.person_rounded,
                    color: AppColors.primaryNavy,
                    size: 28.sp,
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.welcomeBack.tr(),
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.backgroundWhite,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '+20 100 000 0000',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.accentGold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(AppStrings.darkMode.tr()),
                  secondary: const Icon(Icons.dark_mode_outlined),
                  value: isDark,
                  activeThumbColor: AppColors.accentGold,
                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.translate_rounded),
                  title: Text(AppStrings.language.tr()),
                  trailing: Text(
                    currentLocale.languageCode == 'ar' ? 'العربية' : 'English',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.accentGold,
                    ),
                  ),
                  onTap: () async {
                    final nextLocale = currentLocale.languageCode == 'ar'
                        ? const Locale('en')
                        : const Locale('ar');
                    await context.setLocale(nextLocale);
                    sl<DioClient>().updateLocale(nextLocale.languageCode);
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.storefront_rounded),
                  title: Text(AppStrings.businessPortal.tr()),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(RouteNames.businessHub),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.chat_bubble_outline_rounded),
                  title: Text(AppStrings.chats.tr()),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(RouteNames.chatList),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          CustomButton(
            label: AppStrings.login.tr(),
            variant: CustomButtonVariant.primaryGold,
            icon: Icons.login_rounded,
            onPressed: () => context.push(RouteNames.login),
          ),
        ],
      ),
    );
  }
}

