import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Result data class containing user's resolved coordinates and human-readable address.
class UserLocationResult {
  final double? latitude;
  final double? longitude;
  final String readableAddress;
  final bool isGpsSource;
  final String? errorMessage;

  const UserLocationResult({
    this.latitude,
    this.longitude,
    required this.readableAddress,
    this.isGpsSource = false,
    this.errorMessage,
  });
}

/// Core location service responsible for GPS permissions, live position retrieval,
/// reverse geocoding to Arabic addresses, and local caching.
class LocationService {
  final SharedPreferences? _prefs;

  static const String _cachedAddressKey = 'cached_user_address';
  static const String _cachedLatKey = 'cached_user_latitude';
  static const String _cachedLngKey = 'cached_user_longitude';
  static const String defaultLocation = 'القاهرة، المعادي';

  LocationService([this._prefs]);

  /// Returns cached address from local storage, or fallback default.
  String getCachedAddress() {
    return _prefs?.getString(_cachedAddressKey) ?? defaultLocation;
  }

  /// Returns cached latitude, if any.
  double? getCachedLatitude() {
    return _prefs?.getDouble(_cachedLatKey);
  }

  /// Returns cached longitude, if any.
  double? getCachedLongitude() {
    return _prefs?.getDouble(_cachedLngKey);
  }

  /// Persists location to shared preferences.
  Future<void> saveLocation(String address, {double? latitude, double? longitude}) async {
    if (_prefs == null) return;
    await _prefs.setString(_cachedAddressKey, address);
    if (latitude != null && longitude != null) {
      await _prefs.setDouble(_cachedLatKey, latitude);
      await _prefs.setDouble(_cachedLngKey, longitude);
    }
  }

  /// Checks if location permission is already granted.
  Future<bool> hasPermission() async {
    try {
      final permission = await Geolocator.checkPermission();
      return permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse;
    } catch (_) {
      return false;
    }
  }

  /// Automatically requests permission if needed, then determines user live GPS position
  /// and performs reverse geocoding to Arabic.
  /// Falls back gracefully to cached/default location without throwing unhandled exceptions.
  Future<UserLocationResult> determinePosition({bool isArabic = true}) async {
    final fallbackAddress = getCachedAddress();

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return UserLocationResult(
          readableAddress: fallbackAddress,
          isGpsSource: false,
          errorMessage: isArabic
              ? 'خدمات الموقع (GPS) غير مفعلة في الهاتف'
              : 'Location services are disabled on your device.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        // Automatically ask user for permission if not yet granted
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return UserLocationResult(
            readableAddress: fallbackAddress,
            isGpsSource: false,
            errorMessage: isArabic
                ? 'تم رفض إذن الوصول إلى الموقع'
                : 'Location permission was denied.',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return UserLocationResult(
          readableAddress: fallbackAddress,
          isGpsSource: false,
          errorMessage: isArabic
              ? 'إذن الموقع مرفوض دائماً. يمكنك تفعيله من إعدادات الهاتف'
              : 'Location permission permanently denied. Enable from settings.',
        );
      }

      // Step 1: Check last known position for instant responsiveness
      Position? position;
      try {
        position = await Geolocator.getLastKnownPosition();
      } catch (e) {
        debugPrint('getLastKnownPosition info: $e');
      }

      // Step 2: If no last known position, query current position with low/balanced accuracy (fastest fix)
      if (position == null) {
        try {
          position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 3),
            ),
          );
        } catch (e) {
          debugPrint(
            'LocationService: No GPS fix from simulator/device ($e). '
            'Tip: In iOS Simulator, select Features > Location > Custom Location.',
          );
        }
      }

      if (position != null) {
        final address = await getAddressFromCoordinates(
          position.latitude,
          position.longitude,
          isArabic: isArabic,
        );

        await saveLocation(
          address,
          latitude: position.latitude,
          longitude: position.longitude,
        );

        return UserLocationResult(
          latitude: position.latitude,
          longitude: position.longitude,
          readableAddress: address,
          isGpsSource: true,
        );
      }

      return UserLocationResult(
        readableAddress: fallbackAddress,
        isGpsSource: false,
      );
    } catch (e) {
      debugPrint('LocationService determinePosition caught: $e');
      return UserLocationResult(
        readableAddress: fallbackAddress,
        isGpsSource: false,
      );
    }
  }

  /// Converts (latitude, longitude) into a user-friendly city and neighborhood address.
  Future<String> getAddressFromCoordinates(
    double latitude,
    double longitude, {
    bool isArabic = true,
  }) async {
    try {
      await setLocaleIdentifier(isArabic ? 'ar' : 'en');
      final placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final subLocality = place.subLocality?.trim() ?? '';
        final locality = place.locality?.trim() ?? '';
        final adminArea = place.administrativeArea?.trim() ?? '';

        final governorate = adminArea.isNotEmpty
            ? adminArea
            : (locality.isNotEmpty ? locality : '');

        final district = subLocality.isNotEmpty
            ? subLocality
            : (locality.isNotEmpty && locality != governorate ? locality : '');

        if (governorate.isNotEmpty && district.isNotEmpty) {
          return '$governorate، $district';
        } else if (district.isNotEmpty) {
          return district;
        } else if (governorate.isNotEmpty) {
          return governorate;
        }
      }
    } catch (e) {
      debugPrint('Reverse geocoding error: $e');
    }

    return getCachedAddress();
  }
}
