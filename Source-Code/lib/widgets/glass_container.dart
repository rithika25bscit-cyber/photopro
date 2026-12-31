import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Frosted glassmorphism container with translucent tint, blur, and hairline border.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 26,
    this.blurSigma = 18,
    this.onTap,
    this.tintColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double blurSigma;
  final VoidCallback? onTap;
  final Color? tintColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = tintColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.09)
            : Colors.white.withValues(alpha: 0.68));
    final stroke = borderColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.20)
            : Colors.white.withValues(alpha: 0.85));

    final content = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                fill,
                fill.withValues(alpha: (fill.a * 0.65).clamp(0.04, 0.9)),
              ],
            ),
            border: Border.all(color: stroke, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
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

/// Full-screen purple, pink, blue, and black ambient aurora backdrop.
class AuroraBackground extends StatelessWidget {
  const AuroraBackground({
    super.key,
    required this.child,
    this.isDark = true,
  });

  final Widget child;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark ? PhotoraColors.darkBackdrop : PhotoraColors.lightBackdrop,
        ),
      ),
      child: Stack(
        children: [
          // Glowing purple orb (top-left)
          Positioned(
            left: -80,
            top: -70,
            child: _GlowOrb(
              size: 280,
              color: PhotoraColors.royalIndigo.withValues(alpha: isDark ? 0.42 : 0.22),
            ),
          ),
          // Glowing pink orb (mid-right)
          Positioned(
            right: -90,
            top: 160,
            child: _GlowOrb(
              size: 290,
              color: PhotoraColors.lotusPink.withValues(alpha: isDark ? 0.30 : 0.20),
            ),
          ),
          // Glowing electric blue orb (bottom-left)
          Positioned(
            left: -60,
            bottom: 80,
            child: _GlowOrb(
              size: 260,
              color: PhotoraColors.peacockTeal.withValues(alpha: isDark ? 0.36 : 0.20),
            ),
          ),
          // Subtle cyan accent orb (bottom-right)
          Positioned(
            right: -50,
            bottom: -60,
            child: _GlowOrb(
              size: 220,
              color: PhotoraColors.electricCyan.withValues(alpha: isDark ? 0.20 : 0.14),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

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
