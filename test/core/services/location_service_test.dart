import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yalla_cars/core/services/location_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocationService Tests', () {
    late SharedPreferences prefs;
    late LocationService locationService;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      locationService = LocationService(prefs);
    });

    test('getCachedAddress returns default location when nothing is stored', () {
      expect(locationService.getCachedAddress(), LocationService.defaultLocation);
      expect(locationService.getCachedLatitude(), isNull);
      expect(locationService.getCachedLongitude(), isNull);
    });

    test('saveLocation stores address and coordinates in SharedPreferences', () async {
      await locationService.saveLocation(
        'الجيزة، الشيخ زايد',
        latitude: 30.0131,
        longitude: 31.2089,
      );

      expect(locationService.getCachedAddress(), 'الجيزة، الشيخ زايد');
      expect(locationService.getCachedLatitude(), 30.0131);
      expect(locationService.getCachedLongitude(), 31.2089);
    });

    test('UserLocationResult data class encapsulates GPS details correctly', () {
      const result = UserLocationResult(
        latitude: 29.9602,
        longitude: 31.2569,
        readableAddress: 'القاهرة، المعادي',
        isGpsSource: true,
      );

      expect(result.latitude, 29.9602);
      expect(result.longitude, 31.2569);
      expect(result.readableAddress, 'القاهرة، المعادي');
      expect(result.isGpsSource, isTrue);
      expect(result.errorMessage, isNull);
    });
  });
}

