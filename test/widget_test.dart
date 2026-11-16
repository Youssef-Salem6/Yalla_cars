import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yalla_cars/core/constants/app_colors.dart';
import 'package:yalla_cars/core/di/service_locator.dart';
import 'package:yalla_cars/core/network/dio_client.dart';
import 'package:yalla_cars/core/services/notification_audio_service.dart';
import 'package:yalla_cars/core/theme/app_theme.dart';
import 'package:yalla_cars/core/theme/theme_cubit.dart';
import 'package:yalla_cars/core/utils/validators.dart';
import 'package:yalla_cars/core/widgets/custom_button.dart';
import 'package:yalla_cars/core/widgets/error_view.dart';
import 'package:yalla_cars/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:yalla_cars/features/business_hub/presentation/cubit/business_hub_cubit.dart';
import 'package:yalla_cars/features/car_catalog/presentation/cubit/car_catalog_cubit.dart';
import 'package:yalla_cars/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:yalla_cars/features/home/presentation/cubit/home_cubit.dart';
import 'package:yalla_cars/features/map_services/presentation/cubit/map_services_cubit.dart';
import 'package:yalla_cars/features/marketplaces/presentation/cubit/marketplaces_cubit.dart';
import 'package:yalla_cars/features/my_garage/presentation/cubit/my_garage_cubit.dart';
import 'package:yalla_cars/features/tow_truck/presentation/cubit/tow_truck_cubit.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('YallaCars Brand Tokens & Validators', () {
    test('Brand colors match YallaCars design specifications', () {
      expect(AppColors.primaryNavy, const Color(0xFF101720));
      expect(AppColors.accentGold, const Color(0xFFF5B400));
      expect(AppColors.backgroundWhite, const Color(0xFFFFFFFF));
      expect(AppColors.surfaceGrey, const Color(0xFFF4F6F8));
      expect(AppColors.emergencyRed, const Color(0xFFEF4444));
      expect(AppColors.successGreen, const Color(0xFF10B981));
    });

    test('Egyptian mobile phone validator accepts valid prefixes & formats', () {
      expect(Validators.validateEgyptianPhone('01012345678'), isNull);
      expect(Validators.validateEgyptianPhone('01198765432'), isNull);
      expect(Validators.validateEgyptianPhone('01234567890'), isNull);
      expect(Validators.validateEgyptianPhone('01555555555'), isNull);
      expect(Validators.validateEgyptianPhone('+201012345678'), isNull);
      expect(Validators.validateEgyptianPhone('٠١٠١٢٣٤٥٦٧٨'), isNull);

      expect(Validators.validateEgyptianPhone('01312345678'), isNotNull);
      expect(Validators.validateEgyptianPhone('12345'), isNotNull);
      expect(
        Validators.normalizeEgyptianPhone('01012345678'),
        '+201012345678',
      );
    });

    test('Egyptian license plate validator accepts Arabic & numeric plates', () {
      expect(Validators.validateEgyptianPlate('أ ب ج 123'), isNull);
      expect(Validators.validateEgyptianPlate('س ص ع 4567'), isNull);
      expect(Validators.validateEgyptianPlate('123456'), isNull);
      expect(Validators.validateEgyptianPlate('AB'), isNotNull);
    });
  });

  group('YallaCars Core Theme, DI & Widgets', () {
    test('GetIt service locator initializes core and feature dependencies',
        () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await sl.reset();
      await initServiceLocator(sharedPreferences: prefs);

      expect(sl.isRegistered<DioClient>(), isTrue);
      expect(sl.isRegistered<NotificationAudioService>(), isTrue);
      expect(sl.isRegistered<ThemeCubit>(), isTrue);
      expect(sl.isRegistered<AuthCubit>(), isTrue);
      expect(sl.isRegistered<CarCatalogCubit>(), isTrue);
      expect(sl.isRegistered<MapServicesCubit>(), isTrue);
      expect(sl.isRegistered<MarketplacesCubit>(), isTrue);
      expect(sl.isRegistered<TowTruckCubit>(), isTrue);
      expect(sl.isRegistered<BusinessHubCubit>(), isTrue);
      expect(sl.isRegistered<ChatCubit>(), isTrue);
      expect(sl.isRegistered<MyGarageCubit>(), isTrue);
      expect(sl.isRegistered<HomeCubit>(), isTrue);
    });

    testWidgets('CustomButton and ErrorView render under ScreenUtil & AppTheme',
        (WidgetTester tester) async {
      var pressed = false;
      var retried = false;

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            home: Scaffold(
              body: Column(
                children: [
                  CustomButton(
                    label: 'Primary Gold',
                    variant: CustomButtonVariant.primaryGold,
                    onPressed: () => pressed = true,
                  ),
                  ErrorView(
                    message: 'Something went wrong',
                    retryLabel: 'Retry',
                    onRetry: () => retried = true,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Primary Gold'));
      await tester.pump();
      expect(pressed, isTrue);

      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(retried, isTrue);
    });
  });
}
