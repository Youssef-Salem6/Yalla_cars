import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../cubit/showroom_cubit.dart';
import '../cubit/showroom_state.dart';
import '../widgets/available_cars_grid.dart';
import '../widgets/body_styles_carousel.dart';
import '../widgets/showroom_top_bar.dart';
import '../widgets/top_brands_bar.dart';

class ShowroomPage extends StatelessWidget {
  const ShowroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090F16),
      body: Stack(
        children: [
          // 1. Luxury Obsidian Ambient Golden Radial Glow
          Positioned(
            top: -60.h,
            right: -40.w,
            child: Container(
              width: 300.w,
              height: 300.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accentGold.withValues(alpha: 0.12),
                    AppColors.accentGold.withValues(alpha: 0.04),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 120.h,
            left: -60.w,
            child: Container(
              width: 260.w,
              height: 260.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF0284C7).withValues(alpha: 0.06),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 1.0],
                ),
              ),
            ),
          ),

          // 2. Main Scrollable Content
          SafeArea(
            bottom: false,
            child: BlocBuilder<ShowroomCubit, ShowroomState>(
              builder: (context, state) {
                final cubit = context.read<ShowroomCubit>();

                if (state.isLoading && state.bodyStyles.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accentGold,
                      strokeWidth: 2.5,
                    ),
                  );
                }

                if (state.status == ShowroomStatus.error &&
                    state.bodyStyles.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            size: 54.sp,
                            color: AppColors.emergencyRed,
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            state.errorMessage ??
                                'تعذر تحميل بيانات معرض السيارات',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          ElevatedButton.icon(
                            onPressed: () => cubit.loadShowroom(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.accentGold,
                              foregroundColor: const Color(0xFF101720),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('إعادة المحاولة'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColors.accentGold,
                  backgroundColor: const Color(0xFF141D28),
                  onRefresh: () => cubit.loadShowroom(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section 1: TOP SEARCH & FILTER BAR
                        ShowroomTopBar(
                          totalCarsCount: state.allCars.length > 20
                              ? state.allCars.length
                              : 240,
                          searchQuery: state.searchQuery,
                          hasActiveFilter: state.hasActiveFilter,
                          onSearchChanged: (q) => cubit.updateSearch(q),
                          onFilterTap: () => _showFilterSheet(context, state),
                          onClearFilters: () => cubit.resetFilters(),
                        ),

                        SizedBox(height: 18.h),

                        // Section 2: SECTION A - BODY STYLES CAROUSEL
                        BodyStylesCarousel(
                          bodyStyles: state.bodyStyles,
                          selectedSlug: state.selectedBodyStyleSlug,
                          onSelect: (slug) => cubit.selectBodyStyle(slug),
                          onSeeAll: () => cubit.selectBodyStyle(null),
                        ),

                        SizedBox(height: 18.h),

                        // Section 3: SECTION B - TOP BRANDS
                        TopBrandsBar(
                          brands: state.brands,
                          selectedSlug: state.selectedBrandSlug,
                          onSelect: (slug) => cubit.selectBrand(slug),
                          onSeeAll: () => cubit.selectBrand(null),
                        ),

                        SizedBox(height: 18.h),

                        // Section 4: SECTION C - AVAILABLE CARS GRID
                        AvailableCarsGrid(
                          cars: state.displayedCars,
                          sortBy: state.sortBy,
                          onSortChanged: (s) => cubit.changeSort(s),
                          onCarTap: (car) {
                            // Navigate to Car Details Screen with modelSlug
                            context.push(RouteNames.carDetailsPath(car.slug));
                          },
                        ),

                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context, ShowroomState state) {
    final cubit = context.read<ShowroomCubit>();

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF141D28),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (bottomCtx) {
        return Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'تصفية سيارات المعرض',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      cubit.resetFilters();
                      Navigator.pop(bottomCtx);
                    },
                    child: Text(
                      'إعادة الضبط',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: AppColors.accentGold,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(color: Color(0xFF222F3E)),
              SizedBox(height: 8.h),
              Text(
                'الترتيب حسب السعر والتاريخ:',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: const Color(0xFF94A3B8),
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 10.h),
              Wrap(
                spacing: 8.w,
                children: [
                  ChoiceChip(
                    label: const Text('الأحدث أولاً'),
                    selected: state.sortBy == 'newest',
                    selectedColor: AppColors.accentGold,
                    labelStyle: TextStyle(
                      fontFamily: 'Cairo',
                      color: state.sortBy == 'newest'
                          ? const Color(0xFF101720)
                          : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    backgroundColor: const Color(0xFF090F16),
                    onSelected: (_) {
                      cubit.changeSort('newest');
                      Navigator.pop(bottomCtx);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('الأقل سعراً'),
                    selected: state.sortBy == 'price_asc',
                    selectedColor: AppColors.accentGold,
                    labelStyle: TextStyle(
                      fontFamily: 'Cairo',
                      color: state.sortBy == 'price_asc'
                          ? const Color(0xFF101720)
                          : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    backgroundColor: const Color(0xFF090F16),
                    onSelected: (_) {
                      cubit.changeSort('price_asc');
                      Navigator.pop(bottomCtx);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('الأعلى سعراً'),
                    selected: state.sortBy == 'price_desc',
                    selectedColor: AppColors.accentGold,
                    labelStyle: TextStyle(
                      fontFamily: 'Cairo',
                      color: state.sortBy == 'price_desc'
                          ? const Color(0xFF101720)
                          : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    backgroundColor: const Color(0xFF090F16),
                    onSelected: (_) {
                      cubit.changeSort('price_desc');
                      Navigator.pop(bottomCtx);
                    },
                  ),
                ],
              ),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }
}
