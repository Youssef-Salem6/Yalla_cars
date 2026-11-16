import 'package:easy_localization/easy_localization.dart';

extension SafeLocalizationExtension on String {
  /// Safely translates this key via EasyLocalization.
  /// If translation is missing or EasyLocalization is not initialized (e.g. in tests),
  /// it gracefully returns [fallback].
  String trOr(String fallback, {List<String>? args}) {
    try {
      final translated = tr(this, args: args);
      if (translated != this && translated.isNotEmpty) {
        return translated;
      }
    } catch (_) {}

    if (args != null && args.isNotEmpty) {
      var result = fallback;
      for (final a in args) {
        result = result.replaceFirst('{}', a);
      }
      return result;
    }
    return fallback;
  }
}
