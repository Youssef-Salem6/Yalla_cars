import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yalla_cars/core/di/service_locator.dart';
import 'package:yalla_cars/core/network/api_error_handler.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/features/showroom/data/datasources/showroom_car_detail_mock_data.dart';
import 'package:yalla_cars/features/showroom/domain/entities/body_style_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/brand_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/car_model_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/explore_result_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/model_detail_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/trim_detail_entity.dart';
import 'package:yalla_cars/features/showroom/domain/repositories/showroom_repository.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_model_details_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_trim_details_usecase.dart';
import 'package:yalla_cars/features/showroom/presentation/cubit/car_details_cubit.dart';
import 'package:yalla_cars/features/showroom/presentation/pages/car_details_page.dart';

class _FakeShowroomRepository implements ShowroomRepository {
  @override
  Future<Either<Failure, ExploreResultEntity>> getExplore({
    String? bodyStyle,
    String? brand,
    int modelsLimit = 20,
    String modelsMode = 'sample',
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<BodyStyleEntity>>> getBodyStyles() async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<BrandEntity>>> getBrands() async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<CarModelEntity>>> getBrandModels(String brandSlug) async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<CarModelEntity>>> getShowroomCars({
    String? query,
    String? bodyStyleSlug,
    String? brandSlug,
    String? sortBy,
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, ModelDetailEntity>> getModelDetails(String modelSlug) async {
    return Right(ShowroomCarDetailMockData.getModelFallback(modelSlug).toEntity());
  }

  @override
  Future<Either<Failure, TrimDetailEntity>> getTrimDetails(String trimSlug) async {
    return Right(ShowroomCarDetailMockData.getTrimFallback(trimSlug).toEntity());
  }
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    if (sl.isRegistered<CarDetailsCubit>()) {
      sl.unregister<CarDetailsCubit>();
    }
    final fakeRepo = _FakeShowroomRepository();
    sl.registerFactory<CarDetailsCubit>(
      () => CarDetailsCubit(
        getModelDetailsUseCase: GetModelDetailsUseCase(fakeRepo),
        getTrimDetailsUseCase: GetTrimDetailsUseCase(fakeRepo),
      ),
    );
  });

  tearDown(() {
    if (sl.isRegistered<CarDetailsCubit>()) {
      sl.unregister<CarDetailsCubit>();
    }
  });

  testWidgets('CarDetailsPage renders Opel Karl specifications, price, and actions',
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
          home: const CarDetailsPage(carId: 'opel-karl'),
        ),
      ),
    );

    // Initial pump & wait for cubit data
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    // Verify Car Identity & Title
    expect(find.text('Opel Karl'), findsWidgets);
    expect(find.text('OPEL'), findsOneWidget);

    // Verify Formatted Price
    expect(find.text('1,308,514'), findsWidgets);

    // Verify Specs items
    expect(find.text('120 حصان / HP'), findsOneWidget);
    expect(find.text('1600 CC'), findsOneWidget);

    // Verify Book Test Drive Button
    expect(find.text('احجز تجربة قيادة'), findsOneWidget);

    // Tap Book Test Drive and verify sheet pops up
    await tester.tap(find.text('احجز تجربة قيادة'));
    await tester.pumpAndSettle();

    expect(find.text('طلب حجز تجربة قيادة'), findsOneWidget);
    expect(find.text('تأكيد الحجز الفوري'), findsOneWidget);
  });
}
