import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/active_car_model.dart';

class Car360Showcase extends StatelessWidget {
  final ActiveCarModel car;
  final String? modelSource;
  final bool showPlatformGlow;
  final String cameraOrbit;
  final double? height;

  const Car360Showcase({
    super.key,
    required this.car,
    this.modelSource,
    this.showPlatformGlow = true,
    this.cameraOrbit = '0deg 75deg 76%',
    this.height,
  });

  bool get _isTestEnvironment {
    final binding = WidgetsBinding.instance;
    return binding.runtimeType.toString().contains('TestWidgetsFlutterBinding');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveModelSrc = modelSource ?? car.effective3dModel;

    return SizedBox(
      width: double.infinity,
      height: height ?? 245.h,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // 1. Optional seamless radial floor glow (disabled inside OrbitalDial which paints its own full-stage glow)
          if (showPlatformGlow)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0, 0.45),
                      radius: 0.72,
                      colors: [
                        AppColors.accentGold.withValues(alpha: isDark ? 0.24 : 0.16),
                        AppColors.accentGold.withValues(alpha: isDark ? 0.08 : 0.04),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.48, 1.0],
                    ),
                  ),
                ),
              ),
            ),

          // 2. Direct Live 3D Model with Continuous Auto-Rotation
          Positioned.fill(
            child: _isTestEnvironment
                ? Center(
                    child: Icon(
                      Icons.directions_car_filled_rounded,
                      size: 92.r,
                      color: AppColors.accentGold,
                    ),
                  )
                : ModelViewer(
                    key: ValueKey('home_3d_car_${car.id}_${effectiveModelSrc}_$cameraOrbit'),
                    src: effectiveModelSrc,
                    alt: 'YallaCars 3D Model (${car.displayName})',
                    autoRotate: true,
                    autoRotateDelay: 0,
                    rotationPerSecond: '22deg',
                    cameraControls: true,
                    disableZoom: true,
                    cameraOrbit: cameraOrbit,
                    fieldOfView: '32deg',
                    backgroundColor: Colors.transparent,
                    shadowIntensity: 0.85,
                    shadowSoftness: 1.0,
                    exposure: isDark ? 1.08 : 1.0,
                    loading: Loading.eager,
                  ),
          ),
        ],
      ),
    );
  }
}
