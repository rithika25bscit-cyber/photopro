import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';

class AuthBackdrop extends StatelessWidget {
  const AuthBackdrop({
    super.key,
    required this.colors,
    required this.child,
  });

  final List<Color> colors;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PhotoraColors.voidBlack,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: -80,
              top: -60,
              child: _AuraOrb(
                size: 270,
                color: PhotoraColors.royalIndigo.withValues(alpha: 0.55),
              ),
            ),
            Positioned(
              right: -75,
              top: 120,
              child: _AuraOrb(
                size: 290,
                color: PhotoraColors.lotusPink.withValues(alpha: 0.42),
              ),
            ),
            Positioned(
              left: -40,
              bottom: -70,
              child: _AuraOrb(
                size: 260,
                color: PhotoraColors.peacockTeal.withValues(alpha: 0.50),
              ),
            ),
            Positioned(
              right: 20,
              bottom: 60,
              child: _AuraOrb(
                size: 190,
                color: PhotoraColors.electricCyan.withValues(alpha: 0.25),
              ),
            ),
            SafeArea(child: child),
          ],
        ),
      ),
    );
  }
}

class _AuraOrb extends StatelessWidget {
  const _AuraOrb({required this.size, required this.color});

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
            colors: [color, color.withValues(alpha: 0.0)],
          ),
        ),
      ),
    );
  }
}

class AuthBrandMark extends StatelessWidget {
  const AuthBrandMark({super.key, this.size = 58});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: PhotoraColors.auroraHero,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.45),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: PhotoraColors.lotusPink.withValues(alpha: 0.38),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Icon(
        Icons.camera_enhance_rounded,
        color: Colors.white,
        size: size * 0.5,
      ),
    );
  }
}
