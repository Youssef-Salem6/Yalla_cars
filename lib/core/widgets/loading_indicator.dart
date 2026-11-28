import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../theme/text_styles.dart';

/// Branded loading indicator that plays the animated SMIL SVG car illustration
/// using a transparent native webview engine, with seamless fallback for tests.
class LoadingIndicator extends StatefulWidget {
  final String? message;
  final double? size;
  final Color? color;
  final bool useIllustration;

  const LoadingIndicator({
    super.key,
    this.message,
    this.size,
    this.color,
    this.useIllustration = true,
  });

  @override
  State<LoadingIndicator> createState() => _LoadingIndicatorState();
}

class _LoadingIndicatorState extends State<LoadingIndicator> {
  WebViewController? _webViewController;
  bool _isWebViewReady = false;
  static String? _cachedSvgContent;

  bool get _isSupportedNativePlatform {
    if (kIsWeb) return false;
    try {
      if (Platform.environment.containsKey('FLUTTER_TEST')) return false;
      return Platform.isAndroid || Platform.isIOS || Platform.isMacOS;
    } catch (_) {
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.useIllustration && _isSupportedNativePlatform) {
      _initAnimatedSvgWebView();
    }
  }

  Future<void> _initAnimatedSvgWebView() async {
    try {
      if (_cachedSvgContent == null) {
        _cachedSvgContent =
            await rootBundle.loadString(AppAssets.loadingIllustration);
      }

      final controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.transparent)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageFinished: (_) {
              if (mounted) {
                setState(() => _isWebViewReady = true);
              }
            },
          ),
        );

      final htmlContent = '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html, body {
      background-color: transparent !important;
      background: transparent !important;
      overflow: hidden;
      width: 100vw;
      height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      -webkit-user-select: none;
      user-select: none;
    }
    svg {
      width: 100%;
      height: 100%;
      max-width: 100%;
      max-height: 100%;
      display: block;
    }
  </style>
</head>
<body>
  $_cachedSvgContent
</body>
</html>
''';

      await controller.loadHtmlString(htmlContent);
      if (mounted) {
        setState(() {
          _webViewController = controller;
        });
      }
    } catch (e) {
      debugPrint('LoadingIndicator WebView fallback: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final indicatorColor =
        widget.color ?? (isDark ? AppColors.accentGold : AppColors.primaryNavy);
    final illustrationSize = widget.size ?? 140.w;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.useIllustration)
            Container(
              width: illustrationSize,
              height: illustrationSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: indicatorColor.withValues(
                      alpha: isDark ? 0.20 : 0.10,
                    ),
                    blurRadius: illustrationSize > 50.w ? 24 : 6,
                    spreadRadius: illustrationSize > 50.w ? 2 : 0,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Fallback / Initial frame placeholder
                  SvgPicture.asset(
                    AppAssets.loadingIllustration,
                    fit: BoxFit.contain,
                    placeholderBuilder: (_) => const SizedBox.shrink(),
                  ),

                  // Native Animated SVG player via WebKit / Chromium
                  if (_webViewController != null && _isSupportedNativePlatform)
                    AnimatedOpacity(
                      opacity: _isWebViewReady ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: IgnorePointer(
                        child: WebViewWidget(controller: _webViewController!),
                      ),
                    ),
                ],
              ),
            )
          else
            SizedBox(
              width: widget.size ?? 36.w,
              height: widget.size ?? 36.w,
              child: CircularProgressIndicator(
                strokeWidth: 3.2,
                valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
              ),
            ),
          if (widget.message != null) ...[
            SizedBox(height: 14.h),
            Text(
              widget.message ?? AppStrings.loading.tr(),
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
