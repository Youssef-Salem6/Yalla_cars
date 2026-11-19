import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';

class Car3dViewerPage extends StatefulWidget {
  final String carId;
  final String? modelUrl;

  const Car3dViewerPage({
    super.key,
    required this.carId,
    this.modelUrl,
  });

  @override
  State<Car3dViewerPage> createState() => _Car3dViewerPageState();
}

class _Car3dViewerPageState extends State<Car3dViewerPage> {
  bool _autoRotate = true;

  @override
  Widget build(BuildContext context) {
    final modelSource = widget.modelUrl ?? AppAssets.defaultCarModel3d;

    return Scaffold(
      backgroundColor: AppColors.primaryNavy,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          children: [
            Text(
              'catalog.view_3d'.trOr('معاينة 3D تفاعلية'),
              style: AppTextStyles.titleMedium.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '360° Interactive Showroom',
              style: TextStyle(
                color: AppColors.accentGold,
                fontSize: 11.sp,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: _autoRotate ? 'إيقاف الدوران التلقائي' : 'تشغيل الدوران التلقائي',
            icon: Icon(
              _autoRotate ? Icons.sync_rounded : Icons.sync_disabled_rounded,
              color: _autoRotate ? AppColors.accentGold : Colors.white60,
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              setState(() {
                _autoRotate = !_autoRotate;
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // 1. Interactive 3D Model Viewer
          Positioned.fill(
            child: ModelViewer(
              key: ValueKey('3d_viewer_${widget.carId}_$_autoRotate'),
              src: modelSource,
              alt: 'YallaCars 3D Vehicle Model (${widget.carId})',
              ar: true,
              arModes: const ['scene-viewer', 'webxr', 'quick-look'],
              autoRotate: _autoRotate,
              autoRotateDelay: 1000,
              cameraControls: true,
              backgroundColor: AppColors.primaryNavy,
              shadowIntensity: 1.2,
              shadowSoftness: 0.8,
              exposure: 1.05,
            ),
          ),

          // 2. Bottom Interactive Guide Overlay Pill
          Positioned(
            left: 20.w,
            right: 20.w,
            bottom: 24.h,
            child: SafeArea(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppColors.darkSurface.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: const Color(0xFF283548),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.45),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildGuideItem(
                      icon: Icons.threesixty_rounded,
                      text: 'اسحب للتدوير',
                    ),
                    Container(
                      width: 1,
                      height: 20.h,
                      color: Colors.white24,
                    ),
                    _buildGuideItem(
                      icon: Icons.pinch_rounded,
                      text: 'باعد للتقريب',
                    ),
                    Container(
                      width: 1,
                      height: 20.h,
                      color: Colors.white24,
                    ),
                    _buildGuideItem(
                      icon: Icons.view_in_ar_rounded,
                      text: 'وضع AR',
                      highlight: true,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuideItem({
    required IconData icon,
    required String text,
    bool highlight = false,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 18.sp,
          color: highlight ? AppColors.accentGold : Colors.white70,
        ),
        SizedBox(width: 6.w),
        Text(
          text,
          style: TextStyle(
            color: highlight ? AppColors.accentGold : Colors.white,
            fontSize: 11.5.sp,
            fontWeight: highlight ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
