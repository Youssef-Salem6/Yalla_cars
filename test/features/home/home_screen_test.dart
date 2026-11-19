import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/features/home/data/models/active_car_model.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_cubit.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_state.dart';
import 'package:yalla_cars/features/home/presentation/screens/home_screen.dart';
import 'package:yalla_cars/features/home/presentation/widgets/car_360_showcase.dart';
import 'package:yalla_cars/features/home/presentation/widgets/car_selector_dropdown.dart';
import 'package:yalla_cars/features/home/presentation/widgets/home_top_bar.dart';
import 'package:yalla_cars/features/home/presentation/widgets/services_grid_4x3.dart';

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

      // 1. Top Bar
      expect(find.byType(HomeTopBar), findsOneWidget);
      expect(find.byIcon(Icons.notifications_none_rounded), findsOneWidget);
      expect(find.byIcon(Icons.menu_rounded), findsOneWidget);

      // 2. Greeting Section
      expect(find.text('صباح الخير 👋'), findsOneWidget);
      expect(find.text('كل خدمات عربيتك في مكان واحد'), findsOneWidget);

      // 3. Active Car Selector Dropdown
      expect(find.byType(CarSelectorDropdown), findsOneWidget);
      expect(find.text('Hyundai Elantra 2022'), findsOneWidget);

      // 4. Live 3D Car Showcase Area (Direct 3D with continuous auto-rotation)
      expect(find.byType(Car360Showcase), findsOneWidget);

      // 5. 4x3 Grid of 12 Services
      expect(find.byType(ServicesGrid4x3), findsOneWidget);
      expect(find.text('تشخيص الأعطال'), findsOneWidget);
      expect(find.text('كتالوج العربية'), findsOneWidget);
      expect(find.text('الصيانة'), findsOneWidget);
      expect(find.text('عداد الكيلومترات'), findsOneWidget);
      expect(find.text('طلب ونش (SOS)'), findsOneWidget);
      expect(find.text('قطع الغيار'), findsOneWidget);
      expect(find.text('إضافة'), findsOneWidget);
      expect(find.text('عربية'), findsOneWidget);
      expect(find.text('مقارنة السيارات'), findsOneWidget);
    });
  });
}
