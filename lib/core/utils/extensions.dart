import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import '../di/service_locator.dart';
import '../services/notification_audio_service.dart';

/// Convenient extensions on [BuildContext] for theme, locale directionality & feedback.
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
  bool get isDarkMode => theme.brightness == Brightness.dark;
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  void showAppSnackBar(
    String message, {
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
    bool playSound = true,
  }) {
    if (playSound && sl.isRegistered<NotificationAudioService>()) {
      sl<NotificationAudioService>().playNotificationSound();
    }
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? colorScheme.error : null,
          duration: duration,
        ),
      );
  }
}

/// Spacing helpers built on top of `flutter_screenutil`.
extension NumSpacingExtensions on num {
  SizedBox get verticalSpaceBox => SizedBox(height: h);
  SizedBox get horizontalSpaceBox => SizedBox(width: w);

  String toEgpFormatted({bool includeCurrency = true}) {
    final formatter = intl.NumberFormat('#,##0', 'en_US');
    final formatted = formatter.format(this);
    return includeCurrency ? '$formatted EGP' : formatted;
  }
}

/// Arabic / English digit and formatting helpers.
extension StringExtensions on String {
  String toArabicDigits() {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var result = this;
    for (var i = 0; i < english.length; i++) {
      result = result.replaceAll(english[i], arabic[i]);
    }
    return result;
  }

  String toEnglishDigits() {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var result = this;
    for (var i = 0; i < arabic.length; i++) {
      result = result.replaceAll(arabic[i], english[i]);
    }
    return result;
  }
}

