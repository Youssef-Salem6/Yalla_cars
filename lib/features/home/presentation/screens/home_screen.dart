import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/car_360_showcase.dart';
import '../widgets/home_bottom_actions_bar.dart';
import '../widgets/home_mode_toggle_pills.dart';
import '../widgets/home_orbital_dial.dart';
import '../widgets/home_services_grid_view.dart';
import '../widgets/home_top_bar.dart';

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

class _HomeScreenContent extends StatefulWidget {
  const _HomeScreenContent();

  @override
  State<_HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<_HomeScreenContent> {
  HomeDisplayMode _displayMode = HomeDisplayMode.orbital3d;
  bool _isLookingForCar = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    return Directionality(
      textDirection: isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
      child: Scaffold(
        backgroundColor:
            isDark ? AppColors.darkBackground : const Color(0xFFF6F8FA),
        bottomNavigationBar: const SafeArea(
          top: false,
          child: HomeBottomActionsBar(),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? const [
                      Color(0xFF0C1423),
                      Color(0xFF080D17),
                      Color(0xFF0A111D),
                    ]
                  : const [
                      Color(0xFFF8FAFC),
                      Color(0xFFF1F5F9),
                      Color(0xFFF8FAFC),
                    ],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) {
                return Center(
                  child: LoadingIndicator(
                    size: 150.w,
                    message: isArabic
                        ? 'جاري تجهيز لوحة التحكم والسيارات...'
                        : 'Loading dashboard...',
                  ),
                );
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
                final discoverYour = isArabic ? 'اكتشف ' : 'Discover Your ';
                final nextCar = isArabic ? 'سيارتك القادمة' : 'Next Car';
                final tagline = isArabic
                    ? 'شراء، بيع، صيانة وإدارة سيارتك كلها في مكان واحد'
                    : 'Buy, Sell, Maintain, and Manage Your Car\nAll in One Place';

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
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 1. Top App Bar (Hamburger, Logo, Language Pill, Profile)
                        HomeTopBar(
                          unreadNotifications: state.unreadNotifications,
                        ),

                        SizedBox(height: 6.h),

                        // 2. Hero Header: Discover Your Next Car (Next Car highlighted in Gold)
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: discoverYour,
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? Colors.white
                                      : AppColors.primaryNavy,
                                ),
                              ),
                              TextSpan(
                                text: nextCar,
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accentGold,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 3.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Text(
                            tagline,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? Colors.white70
                                  : AppColors.textSecondaryLight,
                              height: 1.35,
                            ),
                          ),
                        ),

                        SizedBox(height: 8.h),

                        // 3. Central Stage: 3D Orbital Dial OR 3-Column Services Grid
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: _displayMode == HomeDisplayMode.orbital3d
                              ? HomeOrbitalDial(
                                  key: const ValueKey('orbital_dial'),
                                  activeCar: state.car,
                                  availableCars: state.availableCars.isNotEmpty
                                      ? state.availableCars
                                      : [state.car],
                                  onCarSelected: (newCar) {
                                    context.read<HomeCubit>().selectCar(newCar);
                                  },
                                  onOdometerUpdated: (newOdo) {
                                    context
                                        .read<HomeCubit>()
                                        .updateOdometer(newOdo);
                                  },
                                  onAddCarTap: () {
                                    context.go(RouteNames.garage);
                                  },
                                )
                              : Column(
                                  key: const ValueKey('services_grid_view'),
                                  children: [
                                    SizedBox(
                                      height: 155.h,
                                      child: Car360Showcase(
                                        car: state.car,
                                        cameraOrbit: '32deg 76deg 96%',
                                        height: 155.h,
                                      ),
                                    ),
                                    HomeServicesGridView(
                                      car: state.car,
                                      onOdometerUpdated: (newOdo) {
                                        context
                                            .read<HomeCubit>()
                                            .updateOdometer(newOdo);
                                      },
                                      onAddCarTap: () {
                                        context.go(RouteNames.garage);
                                      },
                                    ),
                                  ],
                                ),
                        ),

                        SizedBox(height: 6.h),

                        // 4. Mode Toggle Pills: Looking for a Car | I Own a Car with ⌵ expand toggle
                        HomeModeTogglePills(
                          isLookingForCar: _isLookingForCar,
                          displayMode: _displayMode,
                          onLookingForCarChanged: (val) {
                            setState(() {
                              _isLookingForCar = val;
                              if (val) {
                                _displayMode = HomeDisplayMode.servicesGrid;
                              } else {
                                _displayMode = HomeDisplayMode.orbital3d;
                              }
                            });
                          },
                          onToggleDisplayMode: () {
                            setState(() {
                              _displayMode =
                                  _displayMode == HomeDisplayMode.orbital3d
                                      ? HomeDisplayMode.servicesGrid
                                      : HomeDisplayMode.orbital3d;
                            });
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
      ),
    );
  }
}
