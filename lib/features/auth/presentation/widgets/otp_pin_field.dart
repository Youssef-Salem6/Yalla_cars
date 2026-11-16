import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

/// Luxury 6-digit OTP Pin input widget with glowing active box and SMS paste support.
class OtpPinField extends StatefulWidget {
  final int length;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool autoFocus;

  const OtpPinField({
    super.key,
    this.length = 6,
    required this.controller,
    this.onChanged,
    this.onCompleted,
    this.autoFocus = true,
  });

  @override
  State<OtpPinField> createState() => _OtpPinFieldState();
}

class _OtpPinFieldState extends State<OtpPinField> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    if (widget.autoFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChange(String value) {
    widget.onChanged?.call(value);
    if (value.length == widget.length) {
      widget.onCompleted?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Invisible input field that catches keyboard, paste, and autofill
        Positioned.fill(
          child: Opacity(
            opacity: 0.0,
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(widget.length),
              ],
              onChanged: _onTextChange,
              enableInteractiveSelection: false,
              autofillHints: const [AutofillHints.oneTimeCode],
            ),
          ),
        ),

        // Visual 6-Digit Luxury Cells
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            if (!_focusNode.hasFocus) {
              _focusNode.requestFocus();
            }
          },
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: widget.controller,
            builder: (context, val, _) {
              final text = val.text;
              final currentIndex = text.length;

              return Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(widget.length, (index) {
                    final isFilled = index < text.length;
                    final isFocused = _focusNode.hasFocus &&
                        (index == currentIndex ||
                            (index == widget.length - 1 &&
                                currentIndex == widget.length));

                    final digit = isFilled ? text[index] : '';

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      width: 48.w,
                      height: 56.h,
                      decoration: BoxDecoration(
                        color: isFocused
                            ? (isDark
                                ? AppColors.darkCard
                                : AppColors.backgroundWhite)
                            : (isFilled
                                ? (isDark
                                    ? AppColors.darkSurface
                                    : AppColors.surfaceGrey)
                                : (isDark
                                    ? AppColors.darkSurface
                                    : AppColors.surfaceGrey)),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: isFocused
                              ? AppColors.accentGold
                              : (isFilled
                                  ? AppColors.accentGold.withValues(alpha: 0.5)
                                  : (isDark
                                      ? AppColors.borderDark
                                      : AppColors.borderLight)),
                          width: isFocused ? 2.0 : 1.2,
                        ),
                        boxShadow: isFocused
                            ? [
                                BoxShadow(
                                  color: AppColors.accentGold
                                      .withValues(alpha: 0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        digit,
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

