import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';

enum ServiceCardVariant {
  standard,
  emergencySos,
  addCar,
}

class ServicesGrid4x3 extends StatelessWidget {
  final ActiveCarModel car;
  final ValueChanged<int>? onOdometerUpdated;
  final VoidCallback? onAddCarTap;

  const ServicesGrid4x3({
    super.key,
    required this.car,
    this.onOdometerUpdated,
    this.onAddCarTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultIconColor = isDark ? Colors.white : AppColors.primaryNavy;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        children: [
          // Row 1: AI Car تشخيص الأعطال | كتالوج العربية | الصيانة | عداد الكيلومترات
          Row(
            children: [
              _buildServiceCard(
                title: 'home.service_ai_doctor_short'.trOr('تشخيص الأعطال'),
                subTitle: 'AI Car',
                icon: Icons.memory_rounded,
                iconColor: const Color(0xFF38BDF8),
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.aiDoctor);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_catalog'.trOr('كتالوج العربية'),
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFF93C5FD),
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.carCatalog);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_maintenance_short'.trOr('الصيانة'),
                icon: Icons.build_rounded,
                iconColor: const Color(0xFF38BDF8),
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.map);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_odometer'.trOr('عداد الكيلومترات'),
                icon: Icons.speed_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () => _showOdometerUpdateDialog(context),
              ),
            ],
          ),

          SizedBox(height: 8.h),

          // Row 2: سجل الصيانة | طلب ونش (SOS) | قطع الغيار | مراكز الخدمة
          Row(
            children: [
              _buildServiceCard(
                title: 'home.service_maintenance_history'.trOr('سجل الصيانة'),
                icon: Icons.assignment_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.go(RouteNames.garage);
                },
              ),
              SizedBox(width: 8.w),
              // SPECIAL RED SOS CARD
              _buildServiceCard(
                title: 'home.service_tow_sos'.trOr('طلب ونش (SOS)'),
                icon: Icons.car_crash_rounded,
                iconColor: const Color(0xFFFCA5A5),
                isDark: isDark,
                variant: ServiceCardVariant.emergencySos,
                onTap: () {
                  HapticFeedback.heavyImpact();
                  context.push(RouteNames.towTruckSos);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_spare_parts'.trOr('قطع الغيار'),
                icon: Icons.settings_suggest_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_service_centers'.trOr('مراكز الخدمة'),
                icon: Icons.location_on_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.map);
                },
              ),
            ],
          ),

          SizedBox(height: 8.h),

          // Row 3: إضافة عربية | بيع العربية | تقييم السعر | مقارنة السيارات
          Row(
            children: [
              // SPECIAL GOLD ADD CAR CARD
              _buildServiceCard(
                title: 'home.service_add_car'.trOr('إضافة عربية'),
                icon: Icons.balance_rounded,
                iconColor: const Color(0xFFFF9E0B),
                isDark: isDark,
                variant: ServiceCardVariant.addCar,
                onTap: () {
                  HapticFeedback.mediumImpact();
                  if (onAddCarTap != null) {
                    onAddCarTap!();
                  } else {
                    context.go(RouteNames.garage);
                  }
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_sell_car'.trOr('بيع العربية'),
                icon: Icons.directions_car_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_price_valuation'.trOr('تقييم السعر'),
                icon: Icons.sell_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.marketplaces);
                },
              ),
              SizedBox(width: 8.w),
              _buildServiceCard(
                title: 'home.service_car_comparison'.trOr('مقارنة السيارات'),
                icon: Icons.balance_rounded,
                iconColor: defaultIconColor,
                isDark: isDark,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(RouteNames.carCatalog);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard({
    required String title,
    String? subTitle,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    required bool isDark,
    ServiceCardVariant variant = ServiceCardVariant.standard,
  }) {
    // 1. Ambient back-glow shadows ("الخيالات البيضه الي ورا")
    final List<BoxShadow> shadows;
    // 2. Specular rim gradient ("لمعه في حواف الكارد")
    final Gradient borderGradient;
    // 3. Inner glassy card surface
    final Gradient surfaceGradient;

    switch (variant) {
      case ServiceCardVariant.emergencySos:
        shadows = isDark
            ? [
                BoxShadow(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.35),
                  blurRadius: 18,
                  spreadRadius: 1.5,
                  offset: const Offset(0, 2),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.50),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ];

        borderGradient = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFCA5A5), // Crisp coral specular sheen at top-left
            Color(0xFFEF4444),
            Color(0xFF7F1D1D),
          ],
          stops: [0.0, 0.45, 1.0],
        );

        surfaceGradient = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [
                  Color(0xFF4A141A),
                  Color(0xFF24080C),
                ]
              : const [
                  Color(0xFFFEE2E2),
                  Color(0xFFFECACA),
                ],
        );
        break;

      case ServiceCardVariant.addCar:
        shadows = isDark
            ? [
                BoxShadow(
                  color: const Color(0xFFFF9E0B).withValues(alpha: 0.30),
                  blurRadius: 18,
                  spreadRadius: 1.5,
                  offset: const Offset(0, 2),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.50),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: const Color(0xFFFF9E0B).withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ];

        borderGradient = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFDE68A), // Crisp gold specular sheen at top-left
            Color(0xFFFF9E0B),
            Color(0xFF78350F),
          ],
          stops: [0.0, 0.45, 1.0],
        );

        surfaceGradient = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [
                  Color(0xFF38220D),
                  Color(0xFF1C1106),
                ]
              : const [
                  Color(0xFFFEF3C7),
                  Color(0xFFFDE68A),
                ],
        );
        break;

      case ServiceCardVariant.standard:
        shadows = isDark
            ? [
                // Soft white misty halo ("الخيالات البيضه الي ورا")
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.08),
                  blurRadius: 16,
                  spreadRadius: 1,
                  offset: const Offset(0, 1),
                ),
                // Subtle cyan ambient depth
                BoxShadow(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.04),
                  blurRadius: 20,
                  spreadRadius: 0,
                ),
                // Bottom elevation shadow
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
                BoxShadow(
                  color: AppColors.primaryNavy.withValues(alpha: 0.03),
                  blurRadius: 16,
                  spreadRadius: 1,
                ),
              ];

        borderGradient = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  Colors.white.withValues(alpha: 0.45), // Bright glossy highlight at top-left
                  Colors.white.withValues(alpha: 0.18),
                  const Color(0xFF38BDF8).withValues(alpha: 0.14),
                  Colors.white.withValues(alpha: 0.04), // Fades to bottom-right
                ]
              : [
                  Colors.white,
                  AppColors.borderLight,
                  const Color(0xFFCBD5E1),
                ],
          stops: const [0.0, 0.35, 0.70, 1.0],
        );

        surfaceGradient = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [
                  Color(0xFF182637), // Upper dark glass surface
                  Color(0xFF0D1520), // Lower carbon surface
                ]
              : const [
                  Colors.white,
                  Color(0xFFF8FAFC),
                ],
        );
        break;
    }

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          splashColor: Colors.white.withValues(alpha: 0.12),
          highlightColor: Colors.transparent,
          child: Container(
            height: 78.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: shadows,
              gradient: borderGradient, // Outer specular glossy rim ("لمعه في حواف الكارد")
            ),
            child: Container(
              margin: const EdgeInsets.all(1.2), // Creates 1.2px glossy gradient border
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 5.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                gradient: surfaceGradient,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: iconColor,
                    size: 22.sp,
                  ),
                  SizedBox(height: 3.h),
                  if (subTitle != null) ...[
                    Text(
                      subTitle,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: isDark ? Colors.white : AppColors.primaryNavy,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.bold,
                        height: 1.0,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 1.h),
                  ],
                  if (variant == ServiceCardVariant.addCar) ...[
                    Text(
                      'إضافة',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: isDark ? Colors.white : AppColors.primaryNavy,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'عربية',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: const Color(0xFFFF9E0B),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ] else ...[
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: isDark ? Colors.white : AppColors.textPrimaryLight,
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.15,
                      ),
                      maxLines: subTitle != null ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showOdometerUpdateDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = TextEditingController(text: '${car.currentOdometer}');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkSurface : AppColors.backgroundWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.r),
            side: const BorderSide(color: AppColors.accentGold, width: 1.2),
          ),
          title: Row(
            children: [
              const Icon(Icons.speed_rounded, color: AppColors.accentGold),
              SizedBox(width: 8.w),
              Text(
                'home.update_odometer'.trOr('تحديث قراءة العداد'),
                style: AppTextStyles.titleMedium.copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimaryLight,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أدخل القراءة الحالية لعداد الكيلومترات (كم):',
                  style: TextStyle(
                    color: isDark ? Colors.white70 : AppColors.textSecondaryLight,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'common.km'.trOr('كم'),
                    suffixStyle: const TextStyle(
                      color: AppColors.goldDark,
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    fillColor: isDark ? AppColors.darkCard : AppColors.surfaceGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: isDark ? const Color(0xFF283548) : AppColors.borderLight,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(color: AppColors.accentGold, width: 1.5),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى كتابة رقم العداد';
                    }
                    final parsed = int.tryParse(value.trim());
                    if (parsed == null || parsed < 0) {
                      return 'يرجى إدخال رقم عداد صحيح';
                    }
                    if (parsed < car.currentOdometer) {
                      return 'لا يمكن أن تكون القراءة الجديدة أقل من السابقة';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(
                'common.cancel'.trOr('إلغاء'),
                style: TextStyle(
                  color: isDark ? Colors.white60 : AppColors.textSecondaryLight,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGold,
                foregroundColor: AppColors.primaryNavy,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  final newOdo = int.parse(controller.text.trim());
                  HapticFeedback.mediumImpact();
                  Navigator.pop(dialogCtx);
                  if (onOdometerUpdated != null) {
                    onOdometerUpdated!(newOdo);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم تحديث عداد السيارة بنجاح إلى $newOdo كم'),
                      backgroundColor: AppColors.successGreen,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: Text(
                'common.confirm'.trOr('تأكيد'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}
