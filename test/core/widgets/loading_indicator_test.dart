import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yalla_cars/core/widgets/loading_indicator.dart';

void main() {
  testWidgets('LoadingIndicator renders without error', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, _) => const MaterialApp(
          home: Scaffold(
            body: LoadingIndicator(
              message: 'جاري التحميل...',
            ),
          ),
        ),
      ),
    );

    expect(find.byType(LoadingIndicator), findsOneWidget);
    expect(find.text('جاري التحميل...'), findsOneWidget);
  });
}
