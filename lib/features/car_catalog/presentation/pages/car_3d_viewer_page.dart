import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class Car3dViewerPage extends StatelessWidget {
  final String carId;
  final String? modelUrl;

  const Car3dViewerPage({
    super.key,
    required this.carId,
    this.modelUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${AppStrings.view3d.tr()} • $carId')),
      body: ColoredBox(
        color: AppColors.primaryNavy,
        child: ModelViewer(
          src: modelUrl ?? AppAssets.defaultCarModel3d,
          alt: 'YallaCars 3D Vehicle Model ($carId)',
          ar: true,
          autoRotate: true,
          cameraControls: true,
          backgroundColor: AppColors.primaryNavy,
        ),
      ),
    );
  }
}

