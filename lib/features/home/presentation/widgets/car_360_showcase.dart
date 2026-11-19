import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/active_car_model.dart';

class Car360Showcase extends StatelessWidget {
  final ActiveCarModel car;
  final String? modelSource;

  const Car360Showcase({
    super.key,
    required this.car,
    this.modelSource,
  });

  bool get _isTestEnvironment {
    final binding = WidgetsBinding.instance;
    return binding.runtimeType.toString().contains('TestWidgetsFlutterBinding');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveModelSrc = modelSource ?? car.effective3dModel;

    return Container(
      width: double.infinity,
      height: 245.h,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Expanded Illuminated Neon Glow Ring on Platform (Electric Gold / Orange)
          Positioned(
            bottom: 12.h,
            child: Container(
              width: 320.w,
              height: 56.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.elliptical(320.w, 56.h)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accentGold.withValues(alpha: isDark ? 0.38 : 0.25),
                    blurRadius: isDark ? 46 : 38,
                    spreadRadius: isDark ? 10 : 6,
                  ),
                ],
              ),
            ),
          ),

          // 2. Direct Live 3D Model with Continuous Auto-Rotation (Enlarged viewport)
          Positioned.fill(
            child: _isTestEnvironment
                ? Center(
                    child: Icon(
                      Icons.directions_car_filled_rounded,
                      size: 130.r,
                      color: AppColors.accentGold,
                    ),
                  )
                : ModelViewer(
                    key: ValueKey('home_3d_car_${car.id}_$effectiveModelSrc'),
                    src: effectiveModelSrc,
                    alt: 'YallaCars 3D Model (${car.displayName})',
                    autoRotate: true,
                    autoRotateDelay: 0,
                    rotationPerSecond: '24deg',
                    cameraControls: true,
                    disableZoom: true,
                    cameraOrbit: '0deg 75deg 68%',
                    backgroundColor: Colors.transparent,
                    shadowIntensity: 1.0,
                    shadowSoftness: 0.8,
                    exposure: isDark ? 1.05 : 1.0,
                    loading: Loading.eager,
                  ),
          ),
        ],
      ),
    );
  }
}
