import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/localization_extension.dart';
import '../../data/models/active_car_model.dart';
import 'car_360_showcase.dart';

class HomeOrbitalDial extends StatefulWidget {
  final ActiveCarModel activeCar;
  final List<ActiveCarModel> availableCars;
  final ValueChanged<ActiveCarModel>? onCarSelected;
  final ValueChanged<int>? onOdometerUpdated;
  final VoidCallback? onAddCarTap;

  const HomeOrbitalDial({
    super.key,
    required this.activeCar,
    required this.availableCars,
    this.onCarSelected,
    this.onOdometerUpdated,
    this.onAddCarTap,
  });

  @override
  State<HomeOrbitalDial> createState() => _HomeOrbitalDialState();
}

class _HomeOrbitalDialState extends State<HomeOrbitalDial>
    with TickerProviderStateMixin {
  /// Drives ONLY the orbital stage painter and the 11 orb positions at 60/120fps
  /// without ever triggering rebuilds on the central 3D ModelViewer WebView.
  final ValueNotifier<_DialAnimState> _animState =
      ValueNotifier(const _DialAnimState(angle: 0.0, pulse: 0.0));

  late final AnimationController _momentumController;
  Ticker? _ambientTicker;

  double _rotationAngle = 0.0;
  double _pulsePhase = 0.0;
  Duration? _lastTickElapsed;

  // Touch drag / spin tracking (manual user-controlled spin only)
  double _lastTouchAngle = 0.0;
  double _angularVelocity = 0.0;
  Duration? _lastPanTimestamp;
  int _lastCrownIndex = 0;

  bool get _isTestEnvironment {
    final binding = WidgetsBinding.instance;
    return binding.runtimeType.toString().contains('TestWidgetsFlutterBinding');
  }

  @override
  void initState() {
    super.initState();

    _momentumController = AnimationController.unbounded(vsync: this)
      ..addListener(() {
        _rotationAngle = _momentumController.value;
        _checkCrownHaptic();
        _emitState();
      });

    // Subtle SOS glow pulse only on real devices (dial stays stationary unless spun by user)
    if (!_isTestEnvironment) {
      _ambientTicker = createTicker(_onTick)..start();
    }
  }

  void _onTick(Duration elapsed) {
    final prev = _lastTickElapsed;
    _lastTickElapsed = elapsed;
    if (prev == null) return;

    final dt = (elapsed - prev).inMicroseconds / 1000000.0;
    if (dt <= 0 || dt > 0.1) return;

    // Gentle breathing phase for SOS glow only — does NOT rotate the orbital ring
    _pulsePhase = (_pulsePhase + dt * 2.2) % (2 * math.pi);
    _emitState();
  }

  void _emitState() {
    _animState.value = _DialAnimState(
      angle: _rotationAngle,
      pulse: (math.sin(_pulsePhase) + 1.0) * 0.5, // 0.0 -> 1.0
    );
  }

  void _checkCrownHaptic() {
    const count = 11;
    const step = (2 * math.pi) / count;
    // Normalize rotation angle to find which index is closest to top-center (-pi/2)
    final normalized = (-_rotationAngle % (2 * math.pi) + 2 * math.pi) % (2 * math.pi);
    final index = (normalized / step).round() % count;
    if (index != _lastCrownIndex) {
      _lastCrownIndex = index;
      HapticFeedback.selectionClick();
    }
  }

  void _handlePanStart(DragStartDetails details, Offset center) {
    _momentumController.stop();
    _angularVelocity = 0.0;
    _lastPanTimestamp = details.sourceTimeStamp;

    final pos = details.localPosition;
    _lastTouchAngle = math.atan2(pos.dy - center.dy, pos.dx - center.dx);
  }

  void _handlePanUpdate(DragUpdateDetails details, Offset center) {
    final pos = details.localPosition;
    final currentAngle = math.atan2(pos.dy - center.dy, pos.dx - center.dx);

    var delta = currentAngle - _lastTouchAngle;
    if (delta > math.pi) delta -= 2 * math.pi;
    if (delta < -math.pi) delta += 2 * math.pi;

    _rotationAngle += delta;
    _lastTouchAngle = currentAngle;

    // Track instantaneous angular velocity (rad/s) for smooth inertia release
    final ts = details.sourceTimeStamp;
    if (ts != null && _lastPanTimestamp != null) {
      final dt = (ts - _lastPanTimestamp!).inMicroseconds / 1000000.0;
      if (dt > 0.001 && dt < 0.15) {
        final instantVel = delta / dt;
        _angularVelocity = _angularVelocity * 0.45 + instantVel * 0.55;
      }
    }
    _lastPanTimestamp = ts;

    _checkCrownHaptic();
    _emitState();
  }

  void _handlePanEnd(DragEndDetails details) {
    final clampedVel = _angularVelocity.clamp(-9.5, 9.5);

    if (clampedVel.abs() > 0.25) {
      final simulation = FrictionSimulation(
        0.22, // smooth luxury rotary drag coefficient
        _rotationAngle,
        clampedVel,
      );
      _momentumController.animateWith(simulation);
    }
  }

  @override
  void dispose() {
    _ambientTicker?.dispose();
    _momentumController.dispose();
    _animState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Full-width stage dimensions so ambient radial blur fades smoothly with zero clipping
    final stageWidth = 390.w;
    final stageHeight = 394.h;
    final centerX = stageWidth / 2;
    final centerY = 192.h;
    final stageCenter = Offset(centerX, centerY);

    // Symmetrical ellipse with crisp breathing room around the 3D car & between all 11 orbs
    final rx = 148.w;
    final ry = 148.h;
    final orbSize = 62.w;

    const stepRad = (2 * math.pi) / 11.0;

    final List<_OrbitalServiceNode> nodes = [
      // 0: Top-Center (-90°)
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2,
        titleAr: 'كتالوج\nالعربية',
        titleEn: 'Car\nCatalog',
        icon: Icons.directions_car_outlined,
        onTap: () => context.push(RouteNames.carCatalog),
      ),
      // 1: Top-Right
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 1,
        titleAr: 'طبيب\nالأعطال',
        titleEn: 'AI Car\nDoctor',
        icon: Icons.memory_rounded,
        iconColor: const Color(0xFF38BDF8),
        onTap: () => context.push(RouteNames.aiDoctor),
      ),
      // 2: Upper-Right — Emergency Red
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 2,
        titleAr: 'طلب ونش',
        titleEn: 'SOS\nTow',
        icon: Icons.car_crash_rounded,
        isEmergency: true,
        onTap: () => context.push(RouteNames.towTruckSos),
      ),
      // 3: Middle-Right
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 3,
        titleAr: 'سجل\nالصيانة',
        titleEn: 'Maintenance\nRecord',
        icon: Icons.assignment_outlined,
        onTap: () => context.go(RouteNames.garage),
      ),
      // 4: Lower-Right
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 4,
        titleAr: 'مقارنة\nالسيارات',
        titleEn: 'Compare\nCars',
        icon: Icons.balance_rounded,
        onTap: () => context.push(RouteNames.carCatalog),
      ),
      // 5: Bottom-Right — Car Showroom
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 5,
        titleAr: 'معرض\nالسيارات',
        titleEn: 'Car\nShowroom',
        icon: Icons.storefront_rounded,
        iconColor: AppColors.accentGold,
        onTap: () => context.go(RouteNames.showroom),
      ),
      // 6: Bottom-Left
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 6,
        titleAr: 'بيع\nالعربية',
        titleEn: 'Sell Car',
        icon: Icons.local_offer_outlined,
        onTap: () => context.push(RouteNames.marketplaces),
      ),
      // 7: Lower-Left
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 7,
        titleAr: 'إضافة\nعربية',
        titleEn: 'Add Car',
        icon: Icons.add_circle_outline_rounded,
        iconColor: AppColors.accentGold,
        onTap: widget.onAddCarTap ?? () => context.go(RouteNames.garage),
      ),
      // 8: Middle-Left
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 8,
        titleAr: 'قطع\nالغيار',
        titleEn: 'Spare\nParts',
        icon: Icons.settings_outlined,
        onTap: () => context.push(RouteNames.marketplaces),
      ),
      // 9: Upper-Left
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 9,
        titleAr: 'مراكز\nالخدمة',
        titleEn: 'Service\nCenters',
        icon: Icons.location_on_outlined,
        iconColor: const Color(0xFF38BDF8),
        onTap: () => context.push(RouteNames.map),
      ),
      // 10: Top-Left
      _OrbitalServiceNode(
        baseAngleRad: -math.pi / 2 + stepRad * 10,
        titleAr: 'العداد',
        titleEn: 'Odometer',
        icon: Icons.speed_rounded,
        onTap: () => _showOdometerDialog(context),
      ),
    ];

    final currentCarIndex = widget.availableCars.isNotEmpty
        ? widget.availableCars.indexWhere((c) => c.id == widget.activeCar.id)
        : 0;
    final dotCount = math.min(
      widget.availableCars.length > 1 ? widget.availableCars.length : 3,
      5,
    );

    return SizedBox(
      height: stageHeight,
      width: stageWidth,
      child: GestureDetector(
        key: const Key('orbital_dial_gesture_layer'),
        behavior: HitTestBehavior.translucent,
        onPanStart: (d) => _handlePanStart(d, stageCenter),
        onPanUpdate: (d) => _handlePanUpdate(d, stageCenter),
        onPanEnd: _handlePanEnd,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // 1. Animated Seamless Stage Backdrop, Podium Turntable, HUD Ticks & Rotating Neon Track
            Positioned.fill(
              child: IgnorePointer(
                child: ValueListenableBuilder<_DialAnimState>(
                  valueListenable: _animState,
                  builder: (context, anim, _) {
                    return CustomPaint(
                      painter: _OrbitalStagePainter(
                        centerX: centerX,
                        centerY: centerY,
                        rx: rx,
                        ry: ry,
                        rotationAngle: anim.angle,
                        pulse: anim.pulse,
                        isDark: isDark,
                      ),
                    );
                  },
                ),
              ),
            ),

            // 2. Central 3D Car Model Viewer (Static child — never rebuilt during ring spin!)
            //    Sized & grounded right onto the golden illuminated turntable podium
            Positioned(
              top: centerY - 68.h,
              width: 214.w,
              height: 156.h,
              child: Car360Showcase(
                car: widget.activeCar,
                showPlatformGlow: false,
                cameraOrbit: '32deg 76deg 92%',
                height: 156.h,
              ),
            ),

            // 3. Pagination / Fleet Switcher Dots directly below the 3D car turntable
            Positioned(
              top: centerY + 74.h,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  dotCount,
                  (index) {
                    final isSelected =
                        index == (currentCarIndex >= 0 ? currentCarIndex : 0);
                    return GestureDetector(
                      onTap: () {
                        if (widget.availableCars.length > index &&
                            widget.onCarSelected != null) {
                          HapticFeedback.selectionClick();
                          widget.onCarSelected!(widget.availableCars[index]);
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: EdgeInsets.symmetric(horizontal: 3.5.w),
                        width: isSelected ? 18.w : 6.w,
                        height: 6.w,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.accentGold
                              : (isDark ? Colors.white24 : Colors.black26),
                          borderRadius: BorderRadius.circular(4.r),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppColors.accentGold
                                        .withValues(alpha: 0.55),
                                    blurRadius: 8,
                                  ),
                                ]
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // 4. 11 Upright Orbiting Glassmorphic Service Orbs (interactive spin + tap)
            Positioned.fill(
              child: ValueListenableBuilder<_DialAnimState>(
                valueListenable: _animState,
                builder: (context, anim, _) {
                  return Stack(
                    clipBehavior: Clip.none,
                    children: nodes.map((node) {
                      final angle = node.baseAngleRad + anim.angle;
                      final nodeX = centerX + rx * math.cos(angle);
                      final nodeY = centerY + ry * math.sin(angle);

                      // Subtle focal highlight & scale boost as an orb glides past the Top Crown (-pi/2)
                      final topDiff = _angularDistance(angle, -math.pi / 2);
                      final crownFactor =
                          (1.0 - (topDiff / 0.65)).clamp(0.0, 1.0);
                      final scale = 1.0 + (crownFactor * 0.08);

                      return Positioned(
                        left: nodeX - (orbSize / 2),
                        top: nodeY - (orbSize / 2),
                        child: Transform.scale(
                          scale: scale,
                          child: _buildOrbitalNodeWidget(
                            context,
                            node,
                            isDark,
                            orbSize,
                            crownFactor: crownFactor,
                            pulse: anim.pulse,
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _angularDistance(double a, double b) {
    var diff = (a - b) % (2 * math.pi);
    if (diff > math.pi) diff -= 2 * math.pi;
    if (diff < -math.pi) diff += 2 * math.pi;
    return diff.abs();
  }

  Widget _buildOrbitalNodeWidget(
    BuildContext context,
    _OrbitalServiceNode node,
    bool isDark,
    double orbSize, {
    required double crownFactor,
    required double pulse,
  }) {
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';
    final label = isArabic ? node.titleAr : node.titleEn;
    final isSos = node.isEmergency;

    final Color normalBorder = isDark
        ? Color.lerp(
            const Color(0xFF60A5FA).withValues(alpha: 0.50),
            AppColors.accentGold.withValues(alpha: 0.90),
            crownFactor * 0.75,
          )!
        : Color.lerp(
            const Color(0xFFCBD5E1),
            AppColors.accentGold,
            crownFactor * 0.85,
          )!;

    final Color borderColor =
        isSos ? const Color(0xFFFCA5A5) : normalBorder;

    final double sosAlpha = isDark ? (0.48 + pulse * 0.22) : (0.30 + pulse * 0.14);
    final Color glowColor = isSos
        ? const Color(0xFFEF4444).withValues(alpha: sosAlpha)
        : (isDark
            ? Color.lerp(
                const Color(0xFF38BDF8).withValues(alpha: 0.22),
                AppColors.accentGold.withValues(alpha: 0.36),
                crownFactor,
              )!
            : Colors.black.withValues(alpha: 0.08 + crownFactor * 0.06));

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        node.onTap();
      },
      child: Container(
        width: orbSize,
        height: orbSize,
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isSos
              ? const RadialGradient(
                  center: Alignment(-0.25, -0.35),
                  radius: 0.95,
                  colors: [
                    Color(0xFFEF4444),
                    Color(0xFFB91C1C),
                    Color(0xFF7F1D1D),
                  ],
                )
              : RadialGradient(
                  center: const Alignment(-0.25, -0.38),
                  radius: 0.98,
                  colors: isDark
                      ? [
                          Color.lerp(
                            const Color(0xFF22364F),
                            const Color(0xFF2B3E54),
                            crownFactor,
                          )!,
                          const Color(0xFF111C2D),
                          const Color(0xFF0A111D),
                        ]
                      : const [
                          Colors.white,
                          Color(0xFFF8FAFC),
                          Color(0xFFEFF4F9),
                        ],
                ),
          border: Border.all(
            color: borderColor,
            width: isSos ? 1.65 : (1.15 + crownFactor * 0.45),
          ),
          boxShadow: [
            BoxShadow(
              color: glowColor,
              blurRadius: isSos ? (14 + pulse * 6) : (10 + crownFactor * 6),
              spreadRadius: isSos ? (1.5 + pulse * 1.5) : (crownFactor * 1.2),
            ),
            if (isDark && !isSos)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.50),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              node.icon,
              size: 19.sp,
              color: isSos
                  ? Colors.white
                  : (node.iconColor ??
                      (isDark ? Colors.white : AppColors.primaryNavy)),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: isArabic ? 7.6.sp : 7.4.sp,
                height: 1.08,
                fontWeight: isSos || crownFactor > 0.5
                    ? FontWeight.bold
                    : FontWeight.w600,
                color: isSos
                    ? Colors.white
                    : (isDark
                        ? Colors.white.withValues(alpha: 0.95)
                        : AppColors.primaryNavy),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOdometerDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller =
        TextEditingController(text: '${widget.activeCar.currentOdometer}');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor:
              isDark ? AppColors.darkSurface : AppColors.backgroundWhite,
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
                style: TextStyle(
                  fontFamily: 'Cairo',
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
                    fontFamily: 'Cairo',
                    color:
                        isDark ? Colors.white70 : AppColors.textSecondaryLight,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'كم',
                    suffixStyle: const TextStyle(
                      color: AppColors.accentGold,
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    fillColor:
                        isDark ? AppColors.darkCard : AppColors.surfaceGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                          color: AppColors.accentGold, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(
                'إلغاء',
                style:
                    TextStyle(color: isDark ? Colors.white60 : Colors.black54),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGold,
                foregroundColor: AppColors.primaryNavy,
              ),
              onPressed: () {
                final newOdo = int.tryParse(controller.text.trim());
                if (newOdo != null) {
                  Navigator.pop(dialogCtx);
                  if (widget.onOdometerUpdated != null) {
                    widget.onOdometerUpdated!(newOdo);
                  }
                }
              },
              child: const Text('تأكيد',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }
}

class _DialAnimState {
  final double angle;
  final double pulse;

  const _DialAnimState({
    required this.angle,
    required this.pulse,
  });
}

class _OrbitalServiceNode {
  final double baseAngleRad;
  final String titleAr;
  final String titleEn;
  final IconData icon;
  final Color? iconColor;
  final bool isEmergency;
  final VoidCallback onTap;

  const _OrbitalServiceNode({
    required this.baseAngleRad,
    required this.titleAr,
    required this.titleEn,
    required this.icon,
    this.iconColor,
    this.isEmergency = false,
    required this.onTap,
  });
}

/// Seamless multi-layered pure-code automotive showroom stage painter:
/// - Wide atmospheric studio halo (zero rectangular clipping)
/// - Dual-tone warm amber & cool royal-blue spotlight behind the 3D car
/// - Precision rotating inner HUD compass ticks
/// - 3D-perspective illuminated double-ring golden turntable podium
/// - Rotating glowing orbital track with sweeping comet shimmer
class _OrbitalStagePainter extends CustomPainter {
  final double centerX;
  final double centerY;
  final double rx;
  final double ry;
  final double rotationAngle;
  final double pulse;
  final bool isDark;

  const _OrbitalStagePainter({
    required this.centerX,
    required this.centerY,
    required this.rx,
    required this.ry,
    required this.rotationAngle,
    required this.pulse,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(centerX, centerY);

    // 1. Wide Atmospheric Studio Halo (smooth radial falloff to 0% inside bounds — zero clipping)
    final haloRadius = math.min(size.width, size.height) * 0.50;
    final haloCenter = Offset(centerX, centerY - 8);
    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: isDark
            ? [
                const Color(0xFF1D3B66).withValues(alpha: 0.48),
                const Color(0xFF10223D).withValues(alpha: 0.22),
                Colors.transparent,
              ]
            : [
                const Color(0xFF38BDF8).withValues(alpha: 0.12),
                AppColors.accentGold.withValues(alpha: 0.06),
                Colors.transparent,
              ],
        stops: const [0.0, 0.52, 1.0],
      ).createShader(Rect.fromCircle(center: haloCenter, radius: haloRadius));
    canvas.drawCircle(haloCenter, haloRadius, haloPaint);

    // 2. Soft Warm Golden Showroom Spotlight right behind & beneath the 3D Car
    canvas.save();
    canvas.translate(centerX, centerY + 18);
    canvas.scale(1.28, 0.68);
    final warmRadius = rx * 0.80;
    final warmPaint = Paint()
      ..shader = RadialGradient(
        colors: isDark
            ? [
                const Color(0xFFF5B400).withValues(alpha: 0.28 + pulse * 0.04),
                const Color(0xFFD97706).withValues(alpha: 0.12),
                const Color(0xFF1D4ED8).withValues(alpha: 0.05),
                Colors.transparent,
              ]
            : [
                const Color(0xFFF5B400).withValues(alpha: 0.20),
                const Color(0xFFF5B400).withValues(alpha: 0.07),
                Colors.transparent,
              ],
        stops: isDark ? const [0.0, 0.40, 0.72, 1.0] : const [0.0, 0.50, 1.0],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: warmRadius));
    canvas.drawCircle(Offset.zero, warmRadius, warmPaint);
    canvas.restore();

    // 3. Subtle Rotating Precision HUD Tick Ring (luxury automotive gauge cue)
    const tickCount = 44;
    final innerRx = rx * 0.84;
    final innerRy = ry * 0.84;
    final tickPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < tickCount; i++) {
      final a = (i * 2 * math.pi / tickCount) + rotationAngle * 0.5;
      final isMajor = i % 4 == 0;
      final len = isMajor ? 4.5 : 2.2;
      tickPaint
        ..strokeWidth = isMajor ? 1.1 : 0.7
        ..color = (isDark ? const Color(0xFF93C5FD) : AppColors.primaryNavy)
            .withValues(alpha: isMajor ? (isDark ? 0.22 : 0.14) : (isDark ? 0.10 : 0.07));

      final p1 = Offset(
        centerX + (innerRx - len) * math.cos(a),
        centerY + (innerRy - len) * math.sin(a),
      );
      final p2 = Offset(
        centerX + innerRx * math.cos(a),
        centerY + innerRy * math.sin(a),
      );
      canvas.drawLine(p1, p2, tickPaint);
    }

    // 4. Realistic Ground Contact Shadow directly under the car wheels
    final shadowRect = Rect.fromCenter(
      center: Offset(centerX, centerY + 40),
      width: rx * 0.98,
      height: 24,
    );
    final contactShadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: isDark ? 0.56 : 0.15)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 11);
    canvas.drawOval(shadowRect, contactShadowPaint);

    // 5. Illuminated Double-Ring 3D Turntable Podium directly under the car
    final outerPodiumRect = Rect.fromCenter(
      center: Offset(centerX, centerY + 40),
      width: rx * 1.28,
      height: 40,
    );
    final innerPodiumRect = Rect.fromCenter(
      center: Offset(centerX, centerY + 40),
      width: rx * 1.06,
      height: 30,
    );

    // Soft glowing turntable floor fill
    final podiumFloorPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.accentGold.withValues(alpha: isDark ? 0.16 : 0.10),
          Colors.transparent,
        ],
      ).createShader(outerPodiumRect);
    canvas.drawOval(outerPodiumRect, podiumFloorPaint);

    // Outer podium soft golden bloom
    final podiumGlowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..color = AppColors.accentGold.withValues(alpha: isDark ? 0.30 : 0.18)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawOval(outerPodiumRect, podiumGlowPaint);

    // Outer podium crisp 3D-perspective rim (bright front, soft rear)
    final podiumLinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.accentGold.withValues(alpha: isDark ? 0.10 : 0.06),
          AppColors.accentGold.withValues(alpha: isDark ? 0.58 : 0.36),
          const Color(0xFFFEF08A).withValues(alpha: isDark ? 0.88 : 0.48),
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(outerPodiumRect);
    canvas.drawOval(outerPodiumRect, podiumLinePaint);

    // Subtle inner turntable accent ring
    final innerPodiumPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = AppColors.accentGold.withValues(alpha: isDark ? 0.24 : 0.16);
    canvas.drawOval(innerPodiumRect, innerPodiumPaint);

    // 6. Outer Orbital Track Ring (rotates its luminous gradient comet with the wheel!)
    final trackRect = Rect.fromCenter(
      center: center,
      width: rx * 2,
      height: ry * 2,
    );

    // Soft outer neon track halo
    final trackGlowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..color = (isDark ? const Color(0xFF38BDF8) : AppColors.accentGold)
          .withValues(alpha: isDark ? 0.22 : 0.14)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawOval(trackRect, trackGlowPaint);

    // Crisp rotating gradient ring synced with rotationAngle
    final trackLinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..shader = SweepGradient(
        transform: GradientRotation(rotationAngle),
        colors: isDark
            ? [
                const Color(0xFF38BDF8).withValues(alpha: 0.42),
                const Color(0xFFBAE6FD).withValues(alpha: 0.88),
                AppColors.accentGold.withValues(alpha: 0.72),
                const Color(0xFF38BDF8).withValues(alpha: 0.32),
                const Color(0xFF38BDF8).withValues(alpha: 0.42),
              ]
            : [
                AppColors.accentGold.withValues(alpha: 0.45),
                const Color(0xFF0284C7).withValues(alpha: 0.42),
                AppColors.accentGold.withValues(alpha: 0.45),
              ],
      ).createShader(trackRect);
    canvas.drawOval(trackRect, trackLinePaint);
  }

  @override
  bool shouldRepaint(covariant _OrbitalStagePainter oldDelegate) {
    return oldDelegate.centerX != centerX ||
        oldDelegate.centerY != centerY ||
        oldDelegate.rx != rx ||
        oldDelegate.ry != ry ||
        oldDelegate.rotationAngle != rotationAngle ||
        oldDelegate.pulse != pulse ||
        oldDelegate.isDark != isDark;
  }
}
