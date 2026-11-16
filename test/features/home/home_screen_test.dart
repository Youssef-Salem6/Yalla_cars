import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/features/home/data/models/active_car_model.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_cubit.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_state.dart';
import 'package:yalla_cars/features/home/presentation/screens/home_screen.dart';
import 'package:yalla_cars/features/home/presentation/widgets/active_car_card.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_header.dart';
import 'package:yalla_cars/features/home/presentation/widgets/services_grid.dart';
import 'package:yalla_cars/features/home/presentation/widgets/sos_rescue_banner.dart';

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

    test('initial state is HomeInitial and loadHomeDashboard emits Loading then Loaded',
        () async {
      expect(cubit.state, const HomeInitial());

      final expectedStates = [
        isA<HomeLoading>(),
        isA<HomeLoaded>().having(
          (s) => s.car.make,
          'car make',
          'مرسيدس بنز',
        ),
      ];

      expectLater(cubit.stream, emitsInOrder(expectedStates));

      await cubit.loadHomeDashboard();
    });

    test('updateOdometer recalculates oil health and updates loaded car', () async {
      await cubit.loadHomeDashboard();

      cubit.updateOdometer(43500);

      final state = cubit.state;
      expect(state, isA<HomeLoaded>());
      final loaded = state as HomeLoaded;
      expect(loaded.car.currentOdometer, 43500);
      expect(loaded.car.distanceUntilOilChange, 500);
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
    testWidgets('renders all car-owner dashboard components successfully',
        (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            home: const Scaffold(
              body: HomeScreen(),
            ),
          ),
        ),
      );

      // Initially shows shimmer loading
      expect(find.byType(HomeScreen), findsOneWidget);

      // Wait for cubit data to load (use pump instead of pumpAndSettle due to repeating SOS pulse animation)
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Header components
      expect(find.byType(HomeHeader), findsOneWidget);
      expect(find.textContaining('أحمد'), findsWidgets);

      // Active Car Card
      expect(find.byType(ActiveCarCard), findsOneWidget);
      expect(find.text('مرسيدس بنز C180 AMG'), findsOneWidget);
      expect(find.text('س ق د'), findsOneWidget);
      expect(find.text('9821'), findsOneWidget);

      // SOS Rescue Banner
      expect(find.byType(SosRescueBanner), findsOneWidget);
      expect(find.textContaining('عطلان على الطريق؟'), findsOneWidget);

      // Services Grid
      expect(find.byType(ServicesGrid), findsOneWidget);
      expect(find.text('صيانة وميكانيكا'), findsOneWidget);
      expect(find.text('قطع غيار أصلية'), findsOneWidget);
    });

    testWidgets('tapping location pill opens location picker bottom sheet',
        (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            theme: AppTheme.lightTheme,
            home: const Scaffold(
              body: HomeScreen(),
            ),
          ),
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Tap location pill
      final locationPill = find.textContaining('المعادي');
      expect(locationPill, findsWidgets);
      await tester.tap(locationPill.first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Bottom sheet is visible
      expect(find.text('اختر موقعك الحالي'), findsOneWidget);
      expect(find.textContaining('GPS'), findsWidgets);
      expect(find.text('القاهرة، التجمع الخامس'), findsOneWidget);
    });
  });
}
