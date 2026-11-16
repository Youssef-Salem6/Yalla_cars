import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class AiDoctorPage extends StatefulWidget {
  const AiDoctorPage({super.key});

  @override
  State<AiDoctorPage> createState() => _AiDoctorPageState();
}

class _AiDoctorPageState extends State<AiDoctorPage> {
  final _symptomsController = TextEditingController();

  @override
  void dispose() {
    _symptomsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.garageAiDoctor.tr())),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.garageAiDoctor.tr(),
              style: AppTextStyles.headlineMedium,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              controller: _symptomsController,
              maxLines: 4,
              hint: 'Describe dashboard lights, sounds, or vibration...',
            ),
            SizedBox(height: 20.h),
            CustomButton(
              label: AppStrings.confirm.tr(),
              icon: Icons.psychology_rounded,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

