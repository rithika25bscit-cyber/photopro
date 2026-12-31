import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 22,
    this.blur = 14,
    this.onTap,
    this.tintColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double blur;
  final VoidCallback? onTap;
  final Color? tintColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = tintColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.68));
    final border = borderColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.18)
            : Colors.white.withValues(alpha: 0.85));

    final content = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: border, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: (isDark ? Colors.black : PhotoraColors.electricPurple)
                    .withValues(alpha: isDark ? 0.25 : 0.07),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: child,
          ),
        ),
      ),
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: onTap,
        child: content,
      ),
    );
  }
}

class PhotoraAmbientBackground extends StatelessWidget {
  const PhotoraAmbientBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [
                  Color(0xFF140C2E),
                  Color(0xFF1C103A),
                  Color(0xFF0C1B33),
                  Color(0xFF231326),
                ]
              : const [
                  Color(0xFFF6F0FF),
                  Color(0xFFFFF0F7),
                  Color(0xFFEEF5FF),
                  Color(0xFFFFF4EB),
                ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -70,
            top: -50,
            child: _GlowBlob(
              size: 240,
              color: PhotoraColors.electricPurple.withValues(alpha: isDark ? 0.28 : 0.16),
            ),
          ),
          Positioned(
            right: -65,
            top: 110,
            child: _GlowBlob(
              size: 230,
              color: PhotoraColors.neonPink.withValues(alpha: isDark ? 0.24 : 0.15),
            ),
          ),
          Positioned(
            left: -60,
            bottom: 140,
            child: _GlowBlob(
              size: 220,
              color: PhotoraColors.oceanBlue.withValues(alpha: isDark ? 0.25 : 0.16),
            ),
          ),
          Positioned(
            right: -50,
            bottom: -50,
            child: _GlowBlob(
              size: 250,
              color: PhotoraColors.sunsetOrange.withValues(alpha: isDark ? 0.22 : 0.16),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color,
              color.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
}
