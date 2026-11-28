import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/widgets/loading_indicator.dart';
import '../../../domain/entities/trim_detail_entity.dart';

class CarHeroGallery extends StatefulWidget {
  final List<TrimMediaEntity> media;
  final String fallbackCover;
  final String carTitle;
  final String? carId;
  final int selectedIndex;
  final bool isFavorite;
  final ValueChanged<int> onMediaChanged;
  final VoidCallback onToggleFavorite;

  const CarHeroGallery({
    super.key,
    required this.media,
    required this.fallbackCover,
    required this.carTitle,
    this.carId,
    required this.selectedIndex,
    required this.isFavorite,
    required this.onMediaChanged,
    required this.onToggleFavorite,
  });

  @override
  State<CarHeroGallery> createState() => _CarHeroGalleryState();
}

class _CarHeroGalleryState extends State<CarHeroGallery> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.selectedIndex);
  }

  @override
  void didUpdateWidget(covariant CarHeroGallery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex &&
        _pageController.hasClients &&
        _pageController.page?.round() != widget.selectedIndex) {
      _pageController.animateToPage(
        widget.selectedIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openFullScreenViewer(BuildContext context, int initialIndex) {
    final images = widget.media.isNotEmpty
        ? widget.media.map((m) => m.url).toList()
        : [widget.fallbackCover];

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _FullScreenGalleryViewer(
          images: images,
          initialIndex: initialIndex,
          carTitle: widget.carTitle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final images = widget.media.isNotEmpty
        ? widget.media.map((m) => m.url).toList()
        : [widget.fallbackCover];
    final totalImages = images.length;

    return Column(
      children: [
        // 1. Hero Image Stage with Stack Controls
        Stack(
          children: [
            // Ambient Golden Floor Glow
            Positioned(
              bottom: 0,
              left: 40.w,
              right: 40.w,
              child: Container(
                height: 50.h,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(100.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accentGold.withValues(
                        alpha: isDark ? 0.35 : 0.15,
                      ),
                      blurRadius: 36,
                      spreadRadius: 8,
                    ),
                  ],
                ),
              ),
            ),

            // Interactive PageView
            GestureDetector(
              onTap: () => _openFullScreenViewer(context, widget.selectedIndex),
              child: SizedBox(
                height: 270.h,
                width: double.infinity,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: totalImages,
                  onPageChanged: (index) {
                    HapticFeedback.selectionClick();
                    widget.onMediaChanged(index);
                  },
                  itemBuilder: (context, index) {
                    final imageUrl = images[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: CachedNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Center(
                            child: LoadingIndicator(
                              size: 40.w,
                              color: AppColors.accentGold,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: isDark ? const Color(0xFF141D28) : const Color(0xFFF1F5F9),
                            child: Icon(
                              Icons.directions_car_rounded,
                              size: 64.sp,
                              color: AppColors.accentGold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Top Glassmorphic Navigation Bar
            Positioned(
              top: 10.h,
              left: 16.w,
              right: 16.w,
              child: Row(
                children: [
                  // Back Button
                  _buildGlassCircleButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const Spacer(),

                  // 3D Viewer Shortcut
                  if (widget.carId != null) ...[
                    _buildGlassPillButton(
                      icon: Icons.view_in_ar_rounded,
                      label: '360° 3D',
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.push(RouteNames.carViewer3dPath(widget.carId!));
                      },
                    ),
                    SizedBox(width: 8.w),
                  ],

                  // Share Button
                  _buildGlassCircleButton(
                    icon: Icons.share_rounded,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('تم نسخ رابط مشاركة السيارة بنجاح!'),
                          duration: Duration(seconds: 2),
                          backgroundColor: AppColors.primaryNavy,
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 8.w),

                  // Favorite Button
                  _buildGlassCircleButton(
                    icon: widget.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    iconColor: widget.isFavorite
                        ? AppColors.emergencyRed
                        : (isDark ? Colors.white : AppColors.primaryNavy),
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      widget.onToggleFavorite();
                    },
                  ),
                ],
              ),
            ),

            // Bottom Right Photo Counter Badge
            Positioned(
              bottom: 18.h,
              right: 28.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.20),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.photo_library_rounded,
                      color: AppColors.accentGold,
                      size: 13.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${widget.selectedIndex + 1} / $totalImages',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // 2. Horizontal Thumbnail Strip
        if (totalImages > 1) ...[
          SizedBox(height: 8.h),
          SizedBox(
            height: 52.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: totalImages,
              separatorBuilder: (_, _) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                final isSelected = index == widget.selectedIndex;
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    widget.onMediaChanged(index);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 68.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.accentGold
                            : Colors.transparent,
                        width: isSelected ? 2.0 : 0.0,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.accentGold.withValues(alpha: 0.4),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: CachedNetworkImage(
                        imageUrl: images[index],
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: isDark ? const Color(0xFF141D28) : const Color(0xFFF1F5F9),
                          child: Center(
                            child: LoadingIndicator(
                              size: 16.w,
                              color: AppColors.accentGold,
                            ),
                          ),
                        ),
                        errorWidget: (_, __, ___) => Container(
                          color: isDark ? const Color(0xFF141D28) : const Color(0xFFF1F5F9),
                          child: const Icon(Icons.broken_image_rounded, size: 16),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildGlassCircleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22.r),
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.45),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.22),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 18.sp,
            color: iconColor ?? Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildGlassPillButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: Colors.black.withValues(alpha: 0.45),
            border: Border.all(
              color: AppColors.accentGold.withValues(alpha: 0.6),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16.sp,
                color: AppColors.accentGold,
              ),
              SizedBox(width: 4.w),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: AppColors.accentGold,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FullScreenGalleryViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;
  final String carTitle;

  const _FullScreenGalleryViewer({
    required this.images,
    required this.initialIndex,
    required this.carTitle,
  });

  @override
  State<_FullScreenGalleryViewer> createState() => _FullScreenGalleryViewerState();
}

class _FullScreenGalleryViewerState extends State<_FullScreenGalleryViewer> {
  late int _currentIndex;
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.carTitle,
          style: const TextStyle(
            color: Colors.white,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(right: 16.w, left: 16.w),
              child: Text(
                '${_currentIndex + 1} / ${widget.images.length}',
                style: const TextStyle(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: PageView.builder(
        controller: _controller,
        itemCount: widget.images.length,
        onPageChanged: (i) => setState(() => _currentIndex = i),
        itemBuilder: (context, index) {
          return InteractiveViewer(
            minScale: 0.8,
            maxScale: 4.0,
            child: Center(
              child: CachedNetworkImage(
                imageUrl: widget.images[index],
                fit: BoxFit.contain,
                placeholder: (_, __) => Center(
                  child: LoadingIndicator(
                    size: 50.w,
                    color: AppColors.accentGold,
                  ),
                ),
                errorWidget: (_, __, ___) => const Icon(
                  Icons.broken_image_rounded,
                  color: Colors.white30,
                  size: 60,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
