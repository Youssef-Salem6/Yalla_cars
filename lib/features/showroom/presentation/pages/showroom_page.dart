import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../../../core/widgets/loading_indicator.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final goldColor = isDark ? AppColors.accentGold : const Color(0xFFD97706);
    final bgColor = isDark ? const Color(0xFF090F16) : const Color(0xFFF6F8FA);

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bgColor,
        body: Stack(
          children: [
            // 1. Luxury Obsidian Ambient Golden Radial Glow
            Positioned(
              top: -60.h,
              right: isArabic ? -40.w : null,
              left: isArabic ? null : -40.w,
              child: Container(
                width: 300.w,
                height: 300.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      goldColor.withValues(alpha: isDark ? 0.12 : 0.08),
                      goldColor.withValues(alpha: isDark ? 0.04 : 0.02),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 120.h,
              left: isArabic ? -60.w : null,
              right: isArabic ? null : -60.w,
              child: Container(
                width: 260.w,
                height: 260.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF0284C7)
                          .withValues(alpha: isDark ? 0.06 : 0.04),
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
                    return Center(
                      child: LoadingIndicator(
                        size: 150.w,
                        color: goldColor,
                        message: isArabic
                            ? 'جاري تجهيز معرض السيارات...'
                            : 'Preparing car showroom...',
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
                                  'common.error_generic'.trOr('تعذر تحميل بيانات معرض السيارات'),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: textPrimary,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton.icon(
                              onPressed: () => cubit.loadShowroom(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: goldColor,
                                foregroundColor: isDark
                                    ? const Color(0xFF101720)
                                    : Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text('common.retry'.trOr('إعادة المحاولة')),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: goldColor,
                    backgroundColor: isDark
                        ? const Color(0xFF141D28)
                        : Colors.white,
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
                            totalCarsCount: state.availableCarsCount,
                            searchQuery: state.searchQuery,
                            hasActiveFilter: state.hasActiveFilter,
                            onSearchChanged: (q) => cubit.updateSearch(q),
                            onFilterTap: () =>
                                _showFilterSheet(context, state, isDark, textPrimary, textSecondary, goldColor),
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
                            isLoading: state.isLoading && state.bodyStyles.isNotEmpty,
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
      ),
    );
  }

  void _showFilterSheet(
    BuildContext context,
    ShowroomState state,
    bool isDark,
    Color textPrimary,
    Color textSecondary,
    Color goldColor,
  ) {
    final cubit = context.read<ShowroomCubit>();
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF141D28) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (bottomCtx) {
        return Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'showroom.filter_title'.trOr('تصفية وترتيب المعرض'),
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: textPrimary,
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
                        'showroom.reset_filter'.trOr('إعادة الضبط'),
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: goldColor,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(
                  color: isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0),
                ),
                SizedBox(height: 8.h),
                Text(
                  'showroom.sort_by'.trOr('ترتيب حسب:'),
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: textSecondary,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 10.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    ChoiceChip(
                      label: Text('showroom.sort_newest'.trOr('الأحدث أولاً')),
                      selected: state.sortBy == 'newest',
                      selectedColor: goldColor,
                      labelStyle: TextStyle(
                        fontFamily: 'Cairo',
                        color: state.sortBy == 'newest'
                            ? (isDark ? const Color(0xFF101720) : Colors.white)
                            : textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      backgroundColor:
                          isDark ? const Color(0xFF090F16) : const Color(0xFFF1F5F9),
                      onSelected: (_) {
                        cubit.changeSort('newest');
                        Navigator.pop(bottomCtx);
                      },
                    ),
                    ChoiceChip(
                      label: Text('showroom.sort_price_asc'.trOr('الأقل سعراً')),
                      selected: state.sortBy == 'price_asc',
                      selectedColor: goldColor,
                      labelStyle: TextStyle(
                        fontFamily: 'Cairo',
                        color: state.sortBy == 'price_asc'
                            ? (isDark ? const Color(0xFF101720) : Colors.white)
                            : textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      backgroundColor:
                          isDark ? const Color(0xFF090F16) : const Color(0xFFF1F5F9),
                      onSelected: (_) {
                        cubit.changeSort('price_asc');
                        Navigator.pop(bottomCtx);
                      },
                    ),
                    ChoiceChip(
                      label: Text('showroom.sort_price_desc'.trOr('الأعلى سعراً')),
                      selected: state.sortBy == 'price_desc',
                      selectedColor: goldColor,
                      labelStyle: TextStyle(
                        fontFamily: 'Cairo',
                        color: state.sortBy == 'price_desc'
                            ? (isDark ? const Color(0xFF101720) : Colors.white)
                            : textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      backgroundColor:
                          isDark ? const Color(0xFF090F16) : const Color(0xFFF1F5F9),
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
          ),
        );
      },
    );
  }
}
