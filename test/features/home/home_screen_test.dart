import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/features/home/data/models/active_car_model.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_cubit.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_state.dart';
import 'package:yalla_cars/features/home/presentation/screens/home_screen.dart';
import 'package:yalla_cars/features/home/presentation/widgets/car_360_showcase.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_bottom_actions_bar.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_mode_toggle_pills.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_orbital_dial.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_services_grid_view.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_top_bar.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('ActiveCarModel Unit Tests', () {
    test('computes distance until oil change and formatted plate correctly', () {
      const car = ActiveCarModel(
        id: 'c1',
        make: 'مرسيدس بنز',
        model: 'C180 AMG',
        year: 2023,
        plateLetters: 'س ق د',
        plateNumbers: '9821',
        currentOdometer: 42800,
        nextOilOdometer: 44000,
        oilHealthPercent: 0.85,
      );

      expect(car.plateNumber, 'س ق د 9821');
      expect(car.distanceUntilOilChange, 1200);
      expect(car.oilHealthStatusLabel, 'ممتاز');
      expect(car.displayName, 'مرسيدس بنز C180 AMG 2023');
    });

    test('sampleHyundai returns official mockup vehicle with Elantra 3D model', () {
      final hyundai = ActiveCarModel.sampleHyundai();
      expect(hyundai.make, 'Hyundai');
      expect(hyundai.model, 'Elantra');
      expect(hyundai.year, 2022);
      expect(hyundai.displayName, 'Hyundai Elantra 2022');
      expect(hyundai.effective3dModel, contains('elantra'));
    });

    test('sampleFleet contains all vehicles with corresponding 3D models', () {
      final fleet = ActiveCarModel.sampleFleet();
      expect(fleet.length, 9);
      expect(fleet[0].effective3dModel, contains('elantra'));
      expect(fleet[1].effective3dModel, contains('swift'));
      expect(fleet[2].effective3dModel, contains('challenger'));
      expect(fleet[3].effective3dModel, contains('charger'));
      expect(fleet[4].effective3dModel, contains('lamborghini'));
    });
  });

  group('HomeCubit Unit Tests', () {
    late HomeCubit cubit;

    setUp(() {
      cubit = HomeCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is HomeInitial and loadHomeDashboard emits Loading then Loaded with Hyundai',
        () async {
      expect(cubit.state, const HomeInitial());

      final expectedStates = [
        isA<HomeLoading>(),
        isA<HomeLoaded>().having(
          (s) => s.car.make,
          'car make',
          'Hyundai',
        ),
      ];

      expectLater(cubit.stream, emitsInOrder(expectedStates));

      await cubit.loadHomeDashboard();
    });

    test('updateOdometer recalculates oil health and updates loaded car', () async {
      await cubit.loadHomeDashboard();

      cubit.updateOdometer(35000);

      final state = cubit.state;
      expect(state, isA<HomeLoaded>());
      final loaded = state as HomeLoaded;
      expect(loaded.car.currentOdometer, 35000);
      expect(loaded.car.distanceUntilOilChange, 5000);
    });

    test('selectCar switches the currently active vehicle', () async {
      await cubit.loadHomeDashboard();

      final mercedes = ActiveCarModel.sample();
      cubit.selectCar(mercedes);

      final state = cubit.state as HomeLoaded;
      expect(state.car.make, 'مرسيدس بنز');
      expect(state.car.model, 'C180 AMG');
    });

    test('updateManualLocation updates current location in state', () async {
      await cubit.loadHomeDashboard();
      cubit.updateManualLocation('الجيزة، الشيخ زايد 📍');

      final state = cubit.state as HomeLoaded;
      expect(state.currentLocation, 'الجيزة، الشيخ زايد');
      expect(state.isGpsLocation, isFalse);
    });
  });

  group('Home Screen & Widgets Tests', () {
    testWidgets('renders all mobile mockup components successfully',
        (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar'), Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.darkTheme,
            home: const Scaffold(
              body: HomeScreen(),
            ),
          ),
        ),
      );

      // Initially shows shimmer loading
      expect(find.byType(HomeScreen), findsOneWidget);

      // Wait for cubit data to load
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // 1. Top Bar with hamburger menu, brand logo, and profile avatar
      expect(find.byType(HomeTopBar), findsOneWidget);
      expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
      expect(find.byIcon(Icons.person_outline_rounded), findsOneWidget);

      // 2. Hero Section: Discover Your Next Car
      expect(find.textContaining('اكتشف', findRichText: true), findsOneWidget);
      expect(find.textContaining('سيارتك القادمة', findRichText: true), findsOneWidget);

      // 3. Central Stage: 3D Orbital Dial with Live 3D Car Showcase
      expect(find.byType(HomeOrbitalDial), findsOneWidget);
      expect(find.byType(Car360Showcase), findsOneWidget);

      // 4. Orbital circular service buttons (all 11 evenly spaced glassmorphic orbs)
      expect(find.text('العداد'), findsOneWidget);
      expect(find.text('كتالوج\nالعربية'), findsOneWidget);
      expect(find.text('طبيب\nالأعطال'), findsOneWidget);
      expect(find.text('طلب ونش'), findsOneWidget);
      expect(find.text('سجل\nالصيانة'), findsOneWidget);
      expect(find.text('مقارنة\nالسيارات'), findsOneWidget);
      expect(find.text('معرض\nالسيارات'), findsOneWidget);
      expect(find.text('بيع\nالعربية'), findsOneWidget);
      expect(find.text('إضافة\nعربية'), findsOneWidget);
      expect(find.text('قطع\nالغيار'), findsOneWidget);
      expect(find.text('مراكز\nالخدمة'), findsOneWidget);

      // 4b. Verify interactive orbital dial drag rotates the service buttons smoothly
      final initialCatalogCenter = tester.getCenter(find.text('كتالوج\nالعربية'));
      await tester.drag(
        find.text('كتالوج\nالعربية'),
        const Offset(80, 30),
      );
      await tester.pumpAndSettle();
      final rotatedCatalogCenter = tester.getCenter(find.text('كتالوج\nالعربية'));
      expect(
        (rotatedCatalogCenter - initialCatalogCenter).distance,
        greaterThan(10.0),
      );

      // 5. Mode Toggle Pills: Looking for a Car | I Own a Car
      expect(find.byType(HomeModeTogglePills), findsOneWidget);
      expect(find.text('ابحث عن سيارة'), findsOneWidget);
      expect(find.text('أمتلك سيارة'), findsOneWidget);

      // 6. Bottom Actions Bar: New Cars, Used Cars, Rent a Car, Sell Your Car
      expect(find.byType(HomeBottomActionsBar), findsOneWidget);
      expect(find.text('سيارات جديدة'), findsOneWidget);
      expect(find.text('مستعملة'), findsOneWidget);
      expect(find.text('إيجار سيارات'), findsOneWidget);
      expect(find.text('بيع سيارتك'), findsOneWidget);

      // 7. Toggle to Grid View
      final togglePill = find.text('ابحث عن سيارة');
      await tester.tap(togglePill);
      await tester.pumpAndSettle();

      expect(find.byType(HomeServicesGridView), findsOneWidget);
    });
  });
}
