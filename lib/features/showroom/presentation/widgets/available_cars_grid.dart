import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/car_model_entity.dart';

class AvailableCarsGrid extends StatelessWidget {
  final List<CarModelEntity> cars;
  final String sortBy;
  final ValueChanged<String> onSortChanged;
  final ValueChanged<CarModelEntity> onCarTap;

  const AvailableCarsGrid({
    super.key,
    required this.cars,
    required this.sortBy,
    required this.onSortChanged,
    required this.onCarTap,
  });

  String _getSortLabel() {
    switch (sortBy) {
      case 'price_asc':
        return 'الأقل سعراً ↑';
      case 'price_desc':
        return 'الأعلى سعراً ↓';
      case 'newest':
      default:
        return 'الأحدث • السعر ↕';
    }
  }

  void _cycleSort() {
    HapticFeedback.selectionClick();
    if (sortBy == 'newest') {
      onSortChanged('price_asc');
    } else if (sortBy == 'price_asc') {
      onSortChanged('price_desc');
    } else {
      onSortChanged('newest');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 3.5.w,
                height: 18.h,
                decoration: BoxDecoration(
                  color: AppColors.accentGold,
                  borderRadius: BorderRadius.circular(2.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accentGold.withValues(alpha: 0.6),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'السيارات المتاحة في المعرض',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.5.sp,
                        height: 1.2,
                      ),
                    ),
                    Text(
                      'جاهزة للاستلام الفوري ومفحوصة بالكامل',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: const Color(0xFF94A3B8),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              // Sort Filter Pill
              InkWell(
                onTap: _cycleSort,
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141D28),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: const Color(0xFF222F3E),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _getSortLabel(),
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: AppColors.accentGold,
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 12.h),

        // Empty State or Cars Grid
        if (cars.isEmpty)
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 36.h, horizontal: 20.w),
            margin: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFF141D28),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFF222F3E)),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.search_off_rounded,
                  size: 48.sp,
                  color: const Color(0xFF94A3B8),
                ),
                SizedBox(height: 10.h),
                Text(
                  'لم نجد سيارات مطابقة لبحثك',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'جرب تغيير الفئة أو اسم الماركة لإظهار خيارات أخرى',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: const Color(0xFF94A3B8),
                    fontSize: 11.5.sp,
                  ),
                ),
              ],
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cars.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 0.58,
            ),
            itemBuilder: (context, index) {
              final car = cars[index];
              return _buildCarCard(context, car);
            },
          ),
      ],
    );
  }

  Widget _buildCarCard(BuildContext context, CarModelEntity car) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF141D28),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF222F3E),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onCarTap(car);
          },
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(10.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Tags Row (Body Style & Year/Transmission)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 7.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: AppColors.accentGold.withValues(alpha: 0.3),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        car.bodyStyleEn,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: AppColors.accentGold,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Flexible(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          '${car.year} • ${car.transmission}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: const Color(0xFF94A3B8),
                            fontSize: 8.5.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 6.h),

                // Car Render Image with Golden Glow Underneath the Wheels
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Golden Ambient Underglow
                      Positioned(
                        bottom: 6.h,
                        child: Container(
                          width: 105.w,
                          height: 18.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.elliptical(105.w, 18.h),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accentGold.withValues(
                                  alpha: 0.30,
                                ),
                                blurRadius: 18,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Car Image (45-degree render)
                      CachedNetworkImage(
                        imageUrl: car.cover,
                        fit: BoxFit.contain,
                        placeholder: (context, url) => Center(
                          child: SizedBox(
                            width: 24.w,
                            height: 24.w,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.accentGold,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Image.asset(
                          'assets/images/elantra_car.png',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.directions_car_rounded,
                            size: 48.sp,
                            color: AppColors.accentGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 6.h),

                // Brand & Model Title (e.g. مرسيدس C200)
                Text(
                  car.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Colors.white,
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                // Subtitle English (e.g. Mercedes-Benz C200 AMG)
                Text(
                  car.nameEn,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: const Color(0xFF94A3B8),
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 6.h),

                // Price Row: 3,450,000 ج (Electric Gold)
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        car.formattedPrice,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: AppColors.accentGold,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'كاش',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: const Color(0xFF94A3B8),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8.h),

                // Action Button: تفاصيل السيارة ➔
                SizedBox(
                  width: double.infinity,
                  height: 32.h,
                  child: ElevatedButton(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      onCarTap(car);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentGold,
                      foregroundColor: const Color(0xFF101720),
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'تفاصيل السيارة',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: const Color(0xFF101720),
                                fontSize: 11.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 13.sp,
                              color: const Color(0xFF101720),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
