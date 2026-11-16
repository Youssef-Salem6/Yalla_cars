import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/error_view.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/active_car_card.dart';
import '../widgets/ai_doctor_card.dart';
import '../widgets/home_header.dart';
import '../widgets/home_shimmer_view.dart';
import '../widgets/quick_tools_strip.dart';
import '../widgets/services_grid.dart';
import '../widgets/sos_rescue_banner.dart';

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

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor:
            isDark ? AppColors.darkBackground : AppColors.backgroundWhite,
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
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: EdgeInsets.only(bottom: 24.h),
                    children: [
                      // 1. Home Header (User, Location, Notifications, Language)
                      HomeHeader(
                        userName: state.userName,
                        currentLocation: state.currentLocation,
                        unreadNotifications: state.unreadNotifications,
                        isLocationLoading: state.isLocationLoading,
                        isGpsLocation: state.isGpsLocation,
                        onNotificationTap: () =>
                            context.push(RouteNames.chatList),
                        onDetectGpsLocation: () async {
                          final result =
                              await context.read<HomeCubit>().detectGpsLocation();
                          if (result != null &&
                              result.errorMessage != null &&
                              context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  result.errorMessage!,
                                  style: const TextStyle(fontFamily: 'Cairo'),
                                ),
                                backgroundColor: AppColors.emergencyRed,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                        onLocationSelected: (loc) {
                          context.read<HomeCubit>().updateManualLocation(loc);
                        },
                      ),

                      // 2. Active Car Card (License Plate, Odometer, Oil Health)
                      ActiveCarCard(
                        car: state.car,
                        onOdometerUpdated: (newOdo) {
                          context.read<HomeCubit>().updateOdometer(newOdo);
                        },
                        onCarTap: () => context.go(RouteNames.garage),
                      ),

                      // 3. Urgent SOS Rescue Banner (Pulsing icon, Tow Request)
                      SosRescueBanner(
                        onSosPressed: () => context.push(RouteNames.towTruckSos),
                      ),

                      // 4. Quick Services Grid (6 Touch-friendly cards)
                      const ServicesGrid(),

                      // 5. AI Car Doctor Self-Diagnosis Card
                      const AiDoctorCard(),

                      // 6. Quick Daily Driver Tools Strip (Parking, Fuel, Tires)
                      const QuickToolsStrip(),
                    ],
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

