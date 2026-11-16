import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';

class MapServicesPage extends StatefulWidget {
  const MapServicesPage({super.key});

  @override
  State<MapServicesPage> createState() => _MapServicesPageState();
}

class _MapServicesPageState extends State<MapServicesPage> {
  static const LatLng _cairoCenter = LatLng(30.0444, 31.2357);
  GoogleMapController? _mapController;
  int _selectedFilter = 0;

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filters = [
      AppStrings.workshops.tr(),
      AppStrings.gasStations.tr(),
      AppStrings.spareParts.tr(),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.mapTitle.tr())),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: _cairoCenter,
              zoom: 12.5,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            onMapCreated: (controller) => _mapController = controller,
            markers: {
              const Marker(
                markerId: MarkerId('yalla_cairo_center'),
                position: _cairoCenter,
                infoWindow: InfoWindow(title: 'YallaCars Cairo Hub'),
              ),
            },
          ),
          Positioned(
            top: 12.h,
            left: 12.w,
            right: 12.w,
            child: SizedBox(
              height: 44.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                separatorBuilder: (_, _) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  final selected = _selectedFilter == index;
                  return ChoiceChip(
                    label: Text(
                      filters[index],
                      style: AppTextStyles.bodySmall.copyWith(
                        color: selected
                            ? AppColors.primaryNavy
                            : AppColors.textPrimaryLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    selected: selected,
                    selectedColor: AppColors.accentGold,
                    backgroundColor: AppColors.backgroundWhite,
                    onSelected: (_) => setState(() => _selectedFilter = index),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

