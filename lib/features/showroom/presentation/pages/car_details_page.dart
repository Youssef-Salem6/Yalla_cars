import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../cubit/car_details_cubit.dart';
import '../cubit/car_details_state.dart';
import '../widgets/car_details/car_comparison_section.dart';
import '../widgets/car_details/car_header_info.dart';
import '../widgets/car_details/car_hero_gallery.dart';
import '../widgets/car_details/car_specs_matrix.dart';
import '../widgets/car_details/car_sticky_bottom_bar.dart';
import '../widgets/car_details/car_year_trim_selector.dart';
import '../widgets/car_details/car_youtube_card.dart';

class CarDetailsPage extends StatelessWidget {
  final String carId;

  const CarDetailsPage({
    super.key,
    required this.carId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => (sl.isRegistered<CarDetailsCubit>()
          ? sl<CarDetailsCubit>()
          : CarDetailsCubit(
              getModelDetailsUseCase: sl(),
              getTrimDetailsUseCase: sl(),
            ))
        ..loadCarDetails(carId),
      child: _CarDetailsView(carId: carId),
    );
  }
}

class _CarDetailsView extends StatelessWidget {
  final String carId;

  const _CarDetailsView({required this.carId});

  void _showTestDriveSheet(BuildContext context, String carName) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return Container(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 30.h),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141D28) : Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            border: Border.all(
              color: AppColors.accentGold.withValues(alpha: 0.5),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white24 : Colors.black12,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 18.h),
              Icon(
                Icons.speed_rounded,
                size: 48.sp,
                color: AppColors.accentGold,
              ),
              SizedBox(height: 12.h),
              Text(
                isArabic ? 'طلب حجز تجربة قيادة' : 'Book a Test Drive',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.primaryNavy,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                isArabic
                    ? 'سيتم تنسيق موعد تجربة قيادة لسيارة $carName مع أقرب معرض معتمد لك.'
                    : 'A test drive for $carName will be scheduled at your nearest authorized dealership.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12.sp,
                  color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentGold,
                    foregroundColor: AppColors.primaryNavy,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    Navigator.pop(sheetCtx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isArabic
                            ? 'تم إرسال طلب تجربة القيادة بنجاح! سيتواصل معك فريق يلا كارز خلال ساعة.'
                            : 'Test drive request submitted successfully!',
                        ),
                        backgroundColor: AppColors.successGreen,
                      ),
                    );
                  },
                  child: Text(
                    isArabic ? 'تأكيد الحجز الفوري' : 'Confirm Booking',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showContactDealerSheet(BuildContext context, String carName) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return Container(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 30.h),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141D28) : Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            border: Border.all(
              color: isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white24 : Colors.black12,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                isArabic ? 'تواصل مع المعرض المعتمد' : 'Contact Dealership',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 17.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.primaryNavy,
                ),
              ),
              SizedBox(height: 16.h),
              ListTile(
                leading: Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFF22C55E).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: const Icon(Icons.chat_rounded, color: Color(0xFF22C55E)),
                ),
                title: Text(
                  isArabic ? 'محادثة عبر واتساب' : 'WhatsApp Chat',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.primaryNavy,
                  ),
                ),
                subtitle: Text(
                  isArabic ? 'استفسر فوراً عن التوفر وأنظمة التقسيط' : 'Instant response for financing & availability',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11.sp,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('جاري فتح محادثة واتساب مع مستشار المبيعات...'),
                      backgroundColor: Color(0xFF22C55E),
                    ),
                  );
                },
              ),
              Divider(color: isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0)),
              ListTile(
                leading: Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    color: AppColors.accentGold.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: const Icon(Icons.phone_rounded, color: AppColors.accentGold),
                ),
                title: Text(
                  isArabic ? 'اتصال هاتفي مباشر' : 'Direct Phone Call',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.primaryNavy,
                  ),
                ),
                subtitle: Text(
                  '19850 - خدمة عملاء يلا كارز',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11.sp,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('جاري الاتصال بـ 19850...'),
                      backgroundColor: AppColors.primaryNavy,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    final bg = isDark ? const Color(0xFF090F16) : const Color(0xFFF8FAFC);

    return Directionality(
      textDirection: isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bg,
        body: BlocBuilder<CarDetailsCubit, CarDetailsState>(
          builder: (context, state) {
            final cubit = context.read<CarDetailsCubit>();

            // 1. Initial / Loading State
            if (state.isLoading && state.model == null) {
              return Center(
                child: LoadingIndicator(
                  size: 150.w,
                  color: AppColors.accentGold,
                  message: isArabic
                      ? 'جاري جلب تفاصيل السيارة والمواصفات...'
                      : 'Loading vehicle specifications...',
                ),
              );
            }

            // 2. Error State
            if (state.hasError && state.model == null) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: 56.sp,
                        color: AppColors.emergencyRed,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        state.errorMessage ?? 'تعذر تحميل بيانات السيارة',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14.sp,
                          color: isDark ? Colors.white70 : AppColors.textPrimaryLight,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accentGold,
                          foregroundColor: AppColors.primaryNavy,
                        ),
                        onPressed: () => cubit.loadCarDetails(carId),
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(isArabic ? 'إعادة المحاولة' : 'Retry'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final model = state.model!;
            final trim = state.trim;
            final fallbackCover = model.years.isNotEmpty && model.years.first.cover.isNotEmpty
                ? model.years.first.cover
                : 'https://img.7zap.com/images/oem/models/Opel_Karl.webp';

            return Stack(
              children: [
                // Top Ambient Golden Radial Glow
                Positioned(
                  top: -80.h,
                  left: 0,
                  right: 0,
                  height: 250.h,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topCenter,
                          radius: 0.9,
                          colors: [
                            AppColors.accentGold.withValues(
                              alpha: isDark ? 0.20 : 0.08,
                            ),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Main Scrollable Body
                SafeArea(
                  bottom: false,
                  child: RefreshIndicator(
                    color: AppColors.accentGold,
                    onRefresh: () => cubit.loadCarDetails(carId),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      padding: EdgeInsets.only(bottom: 96.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Hero Photo Gallery & Glass Bar
                          CarHeroGallery(
                            media: trim?.media ?? const [],
                            fallbackCover: fallbackCover,
                            carTitle: '${model.brandName} ${model.name}',
                            carId: carId,
                            selectedIndex: state.selectedMediaIndex,
                            isFavorite: state.isFavorite,
                            onMediaChanged: cubit.selectMediaIndex,
                            onToggleFavorite: cubit.toggleFavorite,
                          ),

                          SizedBox(height: 14.h),

                          // 2. Car Header Info & Luxury Price Card
                          CarHeaderInfo(
                            model: model,
                            trim: trim,
                          ),

                          SizedBox(height: 18.h),

                          // 3. Years & Trims Selector
                          CarYearTrimSelector(
                            years: model.years,
                            selectedYear: state.selectedYear,
                            selectedTrimSlug: state.selectedTrimSlug,
                            isTrimLoading: state.isTrimLoading,
                            onYearSelected: cubit.selectYear,
                            onTrimSelected: cubit.selectTrim,
                          ),

                          SizedBox(height: 20.h),

                          // 4. Vehicle Technical Facts Matrix
                          if (trim != null) ...[
                            CarSpecsMatrix(facts: trim.facts),
                            SizedBox(height: 22.h),
                          ],

                          // 5. YouTube Video Review Card
                          if (trim?.youtubeReview != null) ...[
                            CarYoutubeCard(review: trim!.youtubeReview!),
                            SizedBox(height: 22.h),
                          ],

                          // 6. Head-to-Head Comparison Card
                          if (model.comparisons.isNotEmpty) ...[
                            CarComparisonSection(comparisons: model.comparisons),
                            SizedBox(height: 20.h),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),

                // Sticky Bottom Action Bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: CarStickyBottomBar(
                    price: trim?.priceAmount ?? '0',
                    currency: isArabic ? 'ج.م' : 'EGP',
                    onBookTestDrive: () => _showTestDriveSheet(context, '${model.brandName} ${model.name}'),
                    onContactDealer: () => _showContactDealerSheet(context, '${model.brandName} ${model.name}'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
