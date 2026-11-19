import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';

class Car360Showcase extends StatefulWidget {
  final ActiveCarModel car;
  final VoidCallback? on360Tap;

  const Car360Showcase({
    super.key,
    required this.car,
    this.on360Tap,
  });

  @override
  State<Car360Showcase> createState() => _Car360ShowcaseState();
}

class _Car360ShowcaseState extends State<Car360Showcase> with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _scaleAnimation;
  int _viewAngleIndex = 0;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _rotateCar(int direction) {
    HapticFeedback.selectionClick();
    _animController.forward().then((_) => _animController.reverse());
    setState(() {
      _viewAngleIndex = (_viewAngleIndex + direction) % 4;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Showcase Stage Container with Car & Chevrons
          SizedBox(
            height: 185.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 1. Glowing Neon Ambient Ring under the car
                Positioned(
                  bottom: 12.h,
                  child: Container(
                    width: 250.w,
                    height: 50.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.elliptical(250.w, 50.h)),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accentGold.withValues(alpha: 0.28),
                          blurRadius: 36,
                          spreadRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),

                // 2. High-Res Car Showcase Image on Neon Platform
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    context.push(RouteNames.carViewer3dPath(widget.car.id));
                  },
                  onHorizontalDragEnd: (details) {
                    if ((details.primaryVelocity ?? 0) > 100) {
                      _rotateCar(-1);
                    } else if ((details.primaryVelocity ?? 0) < -100) {
                      _rotateCar(1);
                    }
                  },
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Hero(
                      tag: 'active_car_${widget.car.id}',
                      child: Image.asset(
                        'assets/images/hyundai_elantra_showcase.png',
                        height: 175.h,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback to highres platform or standard car asset
                          return Image.asset(
                            'assets/images/elantra_highres_platform.png',
                            height: 175.h,
                            fit: BoxFit.contain,
                            errorBuilder: (c, e, s) => Container(
                              height: 160.h,
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.directions_car_filled_rounded,
                                size: 100.r,
                                color: AppColors.accentGold,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                // 3. Left Navigation Arrow (<)
                Positioned(
                  left: 6.w,
                  child: _ChevronCircleButton(
                    icon: Icons.chevron_left_rounded,
                    onTap: () => _rotateCar(-1),
                  ),
                ),

                // 4. Right Navigation Arrow (>)
                Positioned(
                  right: 6.w,
                  child: _ChevronCircleButton(
                    icon: Icons.chevron_right_rounded,
                    onTap: () => _rotateCar(1),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 4.h),

          // 360° Interactive Badge
          GestureDetector(
            onTap: widget.on360Tap ??
                () {
                  HapticFeedback.mediumImpact();
                  context.push(RouteNames.carViewer3dPath(widget.car.id));
                },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.darkSurface.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: Colors.white24,
                  width: 1.0,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.threesixty_rounded,
                    color: Colors.white70,
                    size: 16,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'home.rotate_360'.trOr('360°'),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChevronCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ChevronCircleButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          width: 34.w,
          height: 34.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0x3D101720),
            border: Border.all(
              color: Colors.white24,
              width: 1.2,
            ),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
