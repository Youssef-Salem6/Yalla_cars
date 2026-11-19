import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../../../core/widgets/error_view.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/car_360_showcase.dart';
import '../widgets/car_selector_dropdown.dart';
import '../widgets/home_shimmer_view.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/services_grid_4x3.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => (sl.isRegistered<HomeCubit>() ? sl<HomeCubit>() : HomeCubit())
        ..loadHomeDashboard(),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatelessWidget {
  const _HomeScreenContent();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    return Directionality(
      textDirection: isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
      child: Scaffold(
        backgroundColor:
            isDark ? AppColors.darkBackground : const Color(0xFFF6F8FA),
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) {
                return const HomeShimmerView();
              }

              if (state is HomeError) {
                return Center(
                  child: ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<HomeCubit>().loadHomeDashboard(),
                  ),
                );
              }

              if (state is HomeLoaded) {
                return RefreshIndicator(
                  color: AppColors.accentGold,
                  backgroundColor:
                      isDark ? AppColors.darkCard : AppColors.backgroundWhite,
                  onRefresh: () =>
                      context.read<HomeCubit>().loadHomeDashboard(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 1. Top App Bar (Bell, Logo, Hamburger Menu)
                        HomeTopBar(
                          unreadNotifications: state.unreadNotifications,
                        ),

                        SizedBox(height: 4.h),

                        // 2. Greeting Header Section
                        Text(
                          'home.good_morning'.trOr('صباح الخير 👋'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: isDark
                                ? Colors.white
                                : AppColors.textPrimaryLight,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'home.all_services_one_place'.trOr('كل خدمات عربيتك في مكان واحد'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: isDark
                                ? Colors.white70
                                : AppColors.textSecondaryLight,
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 12.h),

                        // 3. Active Car Selector Pill (Hyundai Elantra 2022 ⌄)
                        CarSelectorDropdown(
                          activeCar: state.car,
                          availableCars: state.availableCars.isNotEmpty
                              ? state.availableCars
                              : [state.car],
                          onCarSelected: (newCar) {
                            context.read<HomeCubit>().selectCar(newCar);
                          },
                          onAddCarTap: () {
                            context.go(RouteNames.garage);
                          },
                        ),

                        // 4. 3D / 360° Car Showcase (Platform, Chevrons, 360° Badge)
                        Car360Showcase(
                          car: state.car,
                        ),

                        SizedBox(height: 10.h),

                        // 5. 4x3 Grid of 12 Services (AI, Catalog, SOS, Sell, Compare...)
                        ServicesGrid4x3(
                          car: state.car,
                          onOdometerUpdated: (newOdo) {
                            context.read<HomeCubit>().updateOdometer(newOdo);
                          },
                          onAddCarTap: () {
                            context.go(RouteNames.garage);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
