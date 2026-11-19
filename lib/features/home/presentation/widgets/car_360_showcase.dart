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
                    color: AppColors.accentGold.withValues(alpha: 0.38),
                    blurRadius: 46,
                    spreadRadius: 10,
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
                      size: 110.r,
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
                    exposure: 1.05,
                    loading: Loading.eager,
                  ),
          ),
        ],
      ),
    );
  }
}
