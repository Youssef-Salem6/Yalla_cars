import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/entities/body_style_entity.dart';

class AllBodyStylesSheet extends StatefulWidget {
  final List<BodyStyleEntity> bodyStyles;
  final String? selectedSlug;
  final ValueChanged<String?> onSelect;

  const AllBodyStylesSheet({
    super.key,
    required this.bodyStyles,
    required this.selectedSlug,
    required this.onSelect,
  });

  static Future<void> show(
    BuildContext context, {
    required List<BodyStyleEntity> bodyStyles,
    required String? selectedSlug,
    required ValueChanged<String?> onSelect,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF141D28) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => AllBodyStylesSheet(
        bodyStyles: bodyStyles,
        selectedSlug: selectedSlug,
        onSelect: onSelect,
      ),
    );
  }

  @override
  State<AllBodyStylesSheet> createState() => _AllBodyStylesSheetState();
}

class _AllBodyStylesSheetState extends State<AllBodyStylesSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BodyStyleEntity> _getFilteredStyles() {
    if (_query.trim().isEmpty) return widget.bodyStyles;
    final q = _query.trim().toLowerCase();
    return widget.bodyStyles.where((style) {
      return style.name.toLowerCase().contains(q) ||
          style.nameEn.toLowerCase().contains(q) ||
          style.slug.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';
    final filtered = _getFilteredStyles();

    final bgCard = isDark ? const Color(0xFF1B2433) : const Color(0xFFF8FAFC);
    final borderCard = isDark ? const Color(0xFF222F3E) : const Color(0xFFE2E8F0);
    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: SafeArea(
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Grab Handle
              Center(
                child: Container(
                  width: 44.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.2)
                        : Colors.black.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              // Sheet Header
              Row(
                children: [
                  Container(
                    width: 3.5.w,
                    height: 18.h,
                    decoration: BoxDecoration(
                      color: AppColors.accentGold,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'showroom.all_body_styles'.trOr('جميع هياكل السيارات'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                          ),
                        ),
                        Text(
                          'showroom.select_body_style_hint'.trOr('اختر هيكل السيارة لتصفية المعرض'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: textSecondary,
                            fontSize: 10.5.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: textSecondary,
                      size: 22.sp,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              // Search Bar
              Container(
                height: 44.h,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F1722) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: borderCard, width: 1),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _query = val),
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: textPrimary,
                    fontSize: 12.5.sp,
                  ),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: textSecondary,
                      size: 19.sp,
                    ),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.clear_rounded,
                              color: textSecondary,
                              size: 18.sp,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    hintText: 'showroom.search_body_styles'.trOr('ابحث عن هيكل السيارة...'),
                    hintStyle: TextStyle(
                      fontFamily: 'Cairo',
                      color: textSecondary,
                      fontSize: 11.5.sp,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              // Quick Action: Clear Filter / Show All Cars
              if (widget.selectedSlug != null)
                Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ActionChip(
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        widget.onSelect(null);
                        Navigator.of(context).pop();
                      },
                      avatar: const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.accentGold,
                        size: 16,
                      ),
                      backgroundColor:
                          AppColors.accentGold.withValues(alpha: 0.15),
                      side: const BorderSide(
                        color: AppColors.accentGold,
                        width: 1,
                      ),
                      label: Text(
                        'showroom.show_all'.trOr('عرض كل السيارات (إلغاء التحديد)'),
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: isDark ? Colors.white : AppColors.primaryNavy,
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

              // Grid Content
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 30.h),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 40.sp,
                                color: textSecondary,
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'showroom.no_body_styles'.trOr('لم يتم العثور على هياكل مطابقة'),
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  color: textSecondary,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: filtered.length,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.45,
                          crossAxisSpacing: 10.w,
                          mainAxisSpacing: 10.h,
                        ),
                        itemBuilder: (context, index) {
                          final item = filtered[index];
                          final isSelected = item.slug == widget.selectedSlug;

                          final cardBg = isSelected
                              ? (isDark
                                  ? const Color(0xFF243042)
                                  : const Color(0xFFFFFBEB))
                              : bgCard;
                          final cardBorderColor = isSelected
                              ? AppColors.accentGold
                              : borderCard;

                          return InkWell(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              widget.onSelect(item.slug);
                              Navigator.of(context).pop();
                            },
                            borderRadius: BorderRadius.circular(14.r),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                color: cardBg,
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(
                                  color: cardBorderColor,
                                  width: isSelected ? 1.5 : 1.0,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: AppColors.accentGold
                                              .withValues(alpha: 0.25),
                                          blurRadius: 8,
                                          spreadRadius: 1,
                                        ),
                                      ]
                                    : [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                              alpha: isDark ? 0.2 : 0.04),
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                              ),
                              child: Stack(
                                children: [
                                  // Selected Indicator
                                  if (isSelected)
                                    PositionedDirectional(
                                      top: 0,
                                      end: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.accentGold,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          size: 12,
                                          color: Color(0xFF101720),
                                        ),
                                      ),
                                    ),

                                  // Body Style Content
                                  Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: 38.h,
                                          child: CachedNetworkImage(
                                            imageUrl: item.image,
                                            fit: BoxFit.contain,
                                            placeholder: (context, url) =>
                                                Center(
                                              child: SizedBox(
                                                width: 30.w,
                                                height: 30.w,
                                                child: const LoadingIndicator(
                                                  size: 26,
                                                  color: AppColors.accentGold,
                                                ),
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) => Icon(
                                              Icons
                                                  .directions_car_filled_rounded,
                                              size: 24.sp,
                                              color: textSecondary,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          isArabic ? item.name : item.nameEn,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Cairo',
                                            color: isSelected
                                                ? (isDark
                                                    ? Colors.white
                                                    : const Color(0xFF0F172A))
                                                : textPrimary,
                                            fontWeight: isSelected
                                                ? FontWeight.bold
                                                : FontWeight.w600,
                                            fontSize: 11.5.sp,
                                          ),
                                        ),
                                        Text(
                                          isArabic ? item.nameEn : item.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Cairo',
                                            color: isSelected
                                                ? AppColors.accentGold
                                                : textSecondary,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
