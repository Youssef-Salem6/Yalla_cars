import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../../core/constants/app_assets.dart';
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
    final effectiveModelSrc = modelSource ?? AppAssets.defaultCarModel3d;

    return Container(
      width: double.infinity,
      height: 200.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Illuminated Neon Glow Ring on Platform (Electric Gold / Orange)
          Positioned(
            bottom: 8.h,
            child: Container(
              width: 250.w,
              height: 48.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.elliptical(250.w, 48.h)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accentGold.withValues(alpha: 0.35),
                    blurRadius: 40,
                    spreadRadius: 8,
                  ),
                ],
              ),
            ),
          ),

          // 2. Direct Live 3D Model with Continuous Auto-Rotation
          Positioned.fill(
            child: _isTestEnvironment
                ? Center(
                    child: Icon(
                      Icons.directions_car_filled_rounded,
                      size: 90.r,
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
                    backgroundColor: Colors.transparent,
                    shadowIntensity: 1.0,
                    shadowSoftness: 0.8,
                    exposure: 1.0,
                    loading: Loading.eager,
                  ),
          ),
        ],
      ),
    );
  }
}
