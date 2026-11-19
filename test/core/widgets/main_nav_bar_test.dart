import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/core/widgets/main_nav_bar.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Widget createNavBarTestWidget({
    int selectedIndex = 0,
    ValueChanged<int>? onTabSelected,
    Brightness brightness = Brightness.dark,
  }) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (context, _) => MaterialApp(
        theme: brightness == Brightness.dark
            ? AppTheme.darkTheme
            : AppTheme.lightTheme,
        home: Scaffold(
          bottomNavigationBar: MainNavBar(
            selectedIndex: selectedIndex,
            onTabSelected: onTabSelected ?? (_) {},
          ),
        ),
      ),
    );
  }

  group('MainNavBar Widget Tests', () {
    testWidgets('renders all 5 navigation tabs with Arabic labels', (tester) async {
      await tester.pumpWidget(createNavBarTestWidget(selectedIndex: 0));
      await tester.pumpAndSettle();

      expect(find.text('الرئيسية'), findsOneWidget);
      expect(find.text('عربياتي'), findsOneWidget);
      expect(find.text('اكتشف'), findsOneWidget);
      expect(find.text('الخدمات'), findsOneWidget);
      expect(find.text('حسابي'), findsOneWidget);

      expect(find.byIcon(Icons.home_rounded), findsOneWidget);
      expect(find.byIcon(Icons.directions_car_outlined), findsOneWidget);
      expect(find.byIcon(Icons.explore_outlined), findsOneWidget);
      expect(find.byIcon(Icons.grid_view_rounded), findsOneWidget);
      expect(find.byIcon(Icons.person_outline_rounded), findsOneWidget);
    });

    testWidgets('calls onTabSelected when an inactive tab is tapped', (tester) async {
      int tappedIndex = -1;
      await tester.pumpWidget(
        createNavBarTestWidget(
          selectedIndex: 0,
          onTabSelected: (index) => tappedIndex = index,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('عربياتي'));
      await tester.pumpAndSettle();
      expect(tappedIndex, 1);

      await tester.tap(find.text('الخدمات'));
      await tester.pumpAndSettle();
      expect(tappedIndex, 3);
    });

    testWidgets('does not call onTabSelected when tapping the already selected tab', (tester) async {
      int callCount = 0;
      await tester.pumpWidget(
        createNavBarTestWidget(
          selectedIndex: 0,
          onTabSelected: (_) => callCount++,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('الرئيسية'));
      await tester.pumpAndSettle();
      expect(callCount, 0);
    });

    testWidgets('renders smoothly in light mode without overflow', (tester) async {
      await tester.pumpWidget(
        createNavBarTestWidget(
          selectedIndex: 2,
          brightness: Brightness.light,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('اكتشف'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
