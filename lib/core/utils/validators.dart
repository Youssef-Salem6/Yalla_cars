import 'package:easy_localization/easy_localization.dart';
import '../constants/app_strings.dart';

/// Input validation utilities tailored for Egyptian automotive standards.
abstract final class Validators {
  /// Validates Egyptian mobile numbers (`010`, `011`, `012`, `015` + 8 digits),
  /// supporting optional `+20` or `0020` prefix and Arabic-Indic numerals.
  static final RegExp _egyptPhoneRegex = RegExp(
    r'^(?:\+?20|0020)?0?1[0125][0-9]{8}$',
  );

  /// Validates standard Egyptian traffic plates:
  /// - Modern format: 2–3 Arabic letters + 3–4 digits (with or without spaces)
  /// - Legacy numeric format: 4–7 digits
  static final RegExp _egyptModernPlateRegex = RegExp(
    r'^[\u0621-\u064A]{2,3}\s*[0-9]{3,4}$',
  );
  static final RegExp _egyptLegacyPlateRegex = RegExp(r'^[0-9]{4,7}$');

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static final RegExp _vinRegex = RegExp(r'^[A-HJ-NPR-Z0-9]{17}$');

  static String? validateRequired(String? value, {String? customMessage}) {
    if (value == null || value.trim().isEmpty) {
      return customMessage ?? AppStrings.validationRequired.tr();
    }
    return null;
  }

  static String? validateEgyptianPhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.validationRequired.tr();
    }
    final normalized = _toWesternDigits(value).replaceAll(RegExp(r'[\s\-]'), '');
    if (!_egyptPhoneRegex.hasMatch(normalized)) {
      return AppStrings.validationInvalidEgyptPhone.tr();
    }
    return null;
  }

  /// Normalizes any valid Egyptian mobile input into `+201XXXXXXXXX` E.164 format.
  static String normalizeEgyptianPhone(String input) {
    final cleaned = _toWesternDigits(input).replaceAll(RegExp(r'[\s\-]'), '');
    if (cleaned.startsWith('+20')) return cleaned;
    if (cleaned.startsWith('0020')) return '+${cleaned.substring(2)}';
    if (cleaned.startsWith('20') && cleaned.length == 12) return '+$cleaned';
    if (cleaned.startsWith('0')) return '+2$cleaned';
    return '+20$cleaned';
  }

  static String? validateEgyptianPlate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.validationRequired.tr();
    }
    final normalized =
        _toWesternDigits(value.trim()).replaceAll(RegExp(r'\s+'), '');
    final spacedNormalized = _toWesternDigits(value.trim())
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAllMapped(
          RegExp(r'([\u0621-\u064A])\s+(?=[\u0621-\u064A])'),
          (m) => m.group(1)!,
        );

    if (_egyptModernPlateRegex.hasMatch(normalized) ||
        _egyptModernPlateRegex.hasMatch(spacedNormalized) ||
        _egyptLegacyPlateRegex.hasMatch(normalized)) {
      return null;
    }
    return AppStrings.validationInvalidEgyptPlate.tr();
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.validationRequired.tr();
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return AppStrings.validationInvalidEmail.tr();
    }
    return null;
  }

  static String? validatePassword(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationRequired.tr();
    }
    if (value.length < minLength) {
      return AppStrings.validationInvalidPassword.tr();
    }
    return null;
  }

  static bool isValidVin(String? value) {
    if (value == null) return false;
    return _vinRegex.hasMatch(value.trim().toUpperCase());
  }

  static String _toWesternDigits(String input) {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var output = input;
    for (var i = 0; i < arabicDigits.length; i++) {
      output = output.replaceAll(arabicDigits[i], '$i');
    }
    return output;
  }
}

