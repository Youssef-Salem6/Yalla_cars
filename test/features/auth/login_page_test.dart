import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/features/auth/presentation/widgets/otp_pin_field.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('OtpPinField Widget Tests', () {
    testWidgets('renders 6 luxury pin boxes and handles digit input and completion',
        (tester) async {
      final controller = TextEditingController();
      String completedPin = '';

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            theme: AppTheme.lightTheme,
            home: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(20),
                child: OtpPinField(
                  length: 6,
                  controller: controller,
                  onCompleted: (val) => completedPin = val,
                ),
              ),
            ),
          ),
        ),
      );

      // Verify 6 digit containers are rendered
      expect(find.byType(AnimatedContainer), findsNWidgets(6));

      // Simulate typing 6 digits via the underlying TextField
      await tester.enterText(find.byType(TextField), '123456');
      await tester.pumpAndSettle();

      expect(completedPin, '123456');
      expect(find.text('1'), findsOneWidget);
      expect(find.text('6'), findsOneWidget);

      controller.dispose();
    });
  });
}
