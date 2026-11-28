import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/features/showroom/domain/entities/body_style_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/brand_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/car_model_entity.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_body_styles_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_brands_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_showroom_cars_usecase.dart';
import 'package:yalla_cars/features/showroom/presentation/cubit/showroom_cubit.dart';
import 'package:yalla_cars/features/showroom/presentation/pages/showroom_page.dart';

class MockGetBodyStylesUseCase extends Mock implements GetBodyStylesUseCase {}
class MockGetBrandsUseCase extends Mock implements GetBrandsUseCase {}
class MockGetShowroomCarsUseCase extends Mock implements GetShowroomCarsUseCase {}

void main() {
  late MockGetBodyStylesUseCase mockGetBodyStyles;
  late MockGetBrandsUseCase mockGetBrands;
  late MockGetShowroomCarsUseCase mockGetShowroomCars;
  late ShowroomCubit cubit;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  const sampleBodyStyles = [
    BodyStyleEntity(
      id: '1',
      slug: 'sedans',
      name: 'سيدان',
      nameEn: 'Sedans',
      image: '',
    ),
    BodyStyleEntity(
      id: '2',
      slug: 'suvs',
      name: 'دفع رباعي',
      nameEn: 'SUVs',
      image: '',
    ),
  ];

  const sampleBrands = [
    BrandEntity(
      id: 'b1',
      slug: 'mercedes',
      name: 'مرسيدس',
      nameEn: 'Mercedes-Benz',
      logo: '',
      countryCode: 'DE',
      modelCount: 10,
    ),
    BrandEntity(
      id: 'b2',
      slug: 'bmw',
      name: 'بي إم دبليو',
      nameEn: 'BMW',
      logo: '',
      countryCode: 'DE',
      modelCount: 9,
    ),
  ];

  const sampleCars = [
    CarModelEntity(
      id: 'c1',
      slug: 'mercedes-c200',
      name: 'مرسيدس C200',
      nameEn: 'Mercedes-Benz C200 AMG',
      brandSlug: 'mercedes',
      brandName: 'مرسيدس',
      bodyStyle: 'سيدان',
      bodyStyleEn: 'Sedan',
      segment: 'سيدان فارهة',
      cover: '',
      year: 2024,
      transmission: 'أوتوماتيك',
      price: 3450000,
      formattedPrice: '3,450,000 ج',
    ),
    CarModelEntity(
      id: 'c2',
      slug: 'bmw-320i',
      name: 'بي إم دبليو 320i',
      nameEn: 'BMW 320i M-Sport',
      brandSlug: 'bmw',
      brandName: 'بي إم دبليو',
      bodyStyle: 'سيدان',
      bodyStyleEn: 'Sedan',
      segment: 'سيدان رياضية',
      cover: '',
      year: 2024,
      transmission: 'أوتوماتيك',
      price: 3250000,
      formattedPrice: '3,250,000 ج',
    ),
  ];

  setUp(() {
    mockGetBodyStyles = MockGetBodyStylesUseCase();
    mockGetBrands = MockGetBrandsUseCase();
    mockGetShowroomCars = MockGetShowroomCarsUseCase();

    when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
    when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
    when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

    cubit = ShowroomCubit(
      getBodyStylesUseCase: mockGetBodyStyles,
      getBrandsUseCase: mockGetBrands,
      getShowroomCarsUseCase: mockGetShowroomCars,
    );
  });

  tearDown(() {
    cubit.close();
  });

  Widget createShowroomTestWidget({ThemeData? theme}) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, _) => MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: theme ?? AppTheme.darkTheme,
        home: BlocProvider.value(
          value: cubit..loadShowroom(),
          child: const ShowroomPage(),
        ),
      ),
    );
  }

  group('ShowroomPage Widget Tests', () {
    testWidgets('renders all 3 sections in Dark Mode', (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(createShowroomTestWidget());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Top Bar
      expect(find.text('معرض السيارات'), findsOneWidget);
      expect(find.text('ابحث بالماركة، الموديل، أو الفئة... 🔍'), findsOneWidget);

      // Section A: Body Styles
      expect(find.text('هياكل السيارات'), findsOneWidget);
      expect(find.text('سيدان'), findsWidgets);
      expect(find.text('دفع رباعي'), findsOneWidget);

      // Section B: Top Brands
      expect(find.text('الماركات والشركات'), findsOneWidget);
      expect(find.text('مرسيدس'), findsWidgets);
      expect(find.text('بي إم دبليو'), findsWidgets);

      // Section C: Available Cars Grid
      expect(find.text('السيارات المتاحة في المعرض'), findsOneWidget);
      expect(find.text('جاهزة للاستلام الفوري ومفحوصة بالكامل'), findsOneWidget);
      expect(find.text('مرسيدس C200'), findsOneWidget);
      expect(find.text('بي إم دبليو 320i'), findsOneWidget);
      expect(find.text('3,450,000 ج'), findsOneWidget);
      expect(find.text('3,250,000 ج'), findsOneWidget);
      expect(find.text('تفاصيل السيارة'), findsNWidgets(2));
    });

    testWidgets('renders correctly in Light Theme Mode', (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(createShowroomTestWidget(theme: AppTheme.lightTheme));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('معرض السيارات'), findsOneWidget);
      expect(find.text('هياكل السيارات'), findsOneWidget);
      expect(find.text('الماركات والشركات'), findsOneWidget);
      expect(find.text('السيارات المتاحة في المعرض'), findsOneWidget);
    });

    testWidgets('typing in search bar filters cars in real-time', (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(createShowroomTestWidget());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.enterText(find.byType(TextField).first, '320i');
      await tester.pump();

      expect(find.text('بي إم دبليو 320i'), findsOneWidget);
      expect(find.text('مرسيدس C200'), findsNothing);
    });

    testWidgets('tapping a body style chip selects it and filters the cars', (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(createShowroomTestWidget());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.text('دفع رباعي'));
      await tester.pump();

      // Since sample cars are sedans, selecting suvs shows empty state
      expect(find.text('لم نجد سيارات مطابقة لبحثك'), findsOneWidget);
    });

    testWidgets('tapping see all on body styles opens AllBodyStylesSheet and selecting updates cubit', (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(createShowroomTestWidget());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Tap first "عرض الكل" (Body Styles)
      await tester.tap(find.text('عرض الكل').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      // Check sheet opened
      expect(find.text('جميع هياكل السيارات'), findsOneWidget);
      expect(find.text('ابحث عن هيكل السيارة...'), findsOneWidget);

      // Tap on 'دفع رباعي' in the modal grid
      await tester.tap(find.text('دفع رباعي').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      // Modal is dismissed, and selection reflected on main screen
      expect(find.text('جميع هياكل السيارات'), findsNothing);
      expect(cubit.state.selectedBodyStyleSlug, 'suvs');
    });
  });
}
