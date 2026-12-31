import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _ambientController;
  late final AnimationController _progressController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _flashOpacity;

  bool _hasCompleted = false;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    );

    _logoScale = Tween<double>(begin: 0.45, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.72, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
      ),
    );

    _flashOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.55), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.55, end: 0.0), weight: 70),
    ]).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.42, 0.78, curve: Curves.easeOut),
      ),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.45, 1.0, curve: Curves.easeOut),
      ),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.45, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _finish();
      }
    });

    _introController.forward();
    _progressController.forward();
  }

  void _finish() {
    if (_hasCompleted || !mounted) return;
    _hasCompleted = true;
    widget.onComplete();
  }

  @override
  void dispose() {
    _introController.dispose();
    _ambientController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _introController,
          _ambientController,
          _progressController,
        ]),
        builder: (context, _) {
          final t = _ambientController.value * 2 * math.pi;
          final shift = (math.sin(t) + 1) / 2;

          final topColor = Color.lerp(
            const Color(0xFF070614),
            const Color(0xFF3B0764),
            shift,
          )!;
          final midColor = Color.lerp(
            const Color(0xFF7C3AED),
            const Color(0xFFDB2777),
            shift,
          )!;
          final bottomColor = Color.lerp(
            const Color(0xFF1D4ED8),
            const Color(0xFF060612),
            shift,
          )!;

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [topColor, midColor, bottomColor],
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Soft glowing bokeh circles
                _BokehOrb(
                  left: -40 + math.sin(t) * 18,
                  top: 70 + math.cos(t) * 14,
                  size: 170,
                  color: PhotoraColors.marigold.withValues(alpha: 0.2),
                ),
                _BokehOrb(
                  right: -50 + math.cos(t) * 16,
                  top: size.height * 0.22 + math.sin(t) * 20,
                  size: 200,
                  color: PhotoraColors.peacockTeal.withValues(alpha: 0.22),
                ),
                _BokehOrb(
                  left: size.width * 0.14 + math.sin(t + 1.4) * 12,
                  bottom: 60 + math.cos(t + 1.4) * 16,
                  size: 180,
                  color: Colors.white.withValues(alpha: 0.12),
                ),

                // Floating Polaroid-style animated picture cards
                _FloatingPhotoCard(
                  left: 24,
                  top: size.height * 0.15 + math.sin(t + 0.4) * 10,
                  angle: -0.22 + math.sin(t * 0.8) * 0.04,
                  icon: Icons.account_balance_rounded,
                  label: 'Heritage',
                  colors: const [PhotoraColors.saffron, PhotoraColors.marigold],
                ),
                _FloatingPhotoCard(
                  right: 22,
                  top: size.height * 0.19 + math.cos(t + 1.1) * 11,
                  angle: 0.20 + math.cos(t * 0.7) * 0.04,
                  icon: Icons.storefront_rounded,
                  label: 'Streets',
                  colors: const [PhotoraColors.peacockTeal, Color(0xFF0088A9)],
                ),
                _FloatingPhotoCard(
                  left: 30,
                  bottom: size.height * 0.20 + math.cos(t + 2.0) * 9,
                  angle: 0.16 + math.sin(t + 1.8) * 0.035,
                  icon: Icons.park_rounded,
                  label: 'Nature',
                  colors: const [PhotoraColors.emeraldSafe, PhotoraColors.peacockTeal],
                ),
                _FloatingPhotoCard(
                  right: 26,
                  bottom: size.height * 0.22 + math.sin(t + 2.6) * 10,
                  angle: -0.18 + math.cos(t + 2.4) * 0.035,
                  icon: Icons.flight_rounded,
                  label: 'Aerial',
                  colors: const [PhotoraColors.lotusPink, PhotoraColors.royalIndigo],
                ),

                // Center logo + typography
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: TextButton(
                            onPressed: _finish,
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.white.withValues(alpha: 0.16),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            child: const Text(
                              'Skip',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        const Spacer(),
                        FadeTransition(
                          opacity: _logoFade,
                          child: ScaleTransition(
                            scale: _logoScale,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Outer pulsing aperture rings
                                _PulseRing(
                                  size: 178 + math.sin(t * 2) * 8,
                                  opacity: 0.14,
                                ),
                                _PulseRing(
                                  size: 148 + math.cos(t * 2) * 6,
                                  opacity: 0.24,
                                ),
                                // Camera logo badge
                                Container(
                                  width: 122,
                                  height: 122,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(34),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.42),
                                      width: 1.4,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: PhotoraColors.lotusPink.withValues(alpha: 0.34),
                                        blurRadius: 34,
                                        offset: const Offset(0, 12),
                                      ),
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.35),
                                        blurRadius: 24,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: CustomPaint(
                                    painter: _CameraLogoPainter(
                                      rotation: _ambientController.value * 2 * math.pi * 0.25,
                                    ),
                                  ),
                                ),
                                // Subtle shutter flash glint
                                IgnorePointer(
                                  child: Container(
                                    width: 122,
                                    height: 122,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: _flashOpacity.value),
                                      borderRadius: BorderRadius.circular(34),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        FadeTransition(
                          opacity: _textFade,
                          child: SlideTransition(
                            position: _textSlide,
                            child: Column(
                              children: [
                                const Text(
                                  'Photora',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 44,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Know your lens. Know your law.\nShoot responsibly across India.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    fontSize: 15,
                                    height: 1.4,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.3),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.gavel_rounded,
                                        color: PhotoraColors.marigold,
                                        size: 15,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        'INDIA LEGAL AWARENESS',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.8,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        // Smooth animated loading progress bar
                        SizedBox(
                          width: 210,
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: _progressController.value,
                                  minHeight: 5,
                                  backgroundColor: Colors.white.withValues(alpha: 0.22),
                                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Preparing your offline law kit...',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BokehOrb extends StatelessWidget {
  const _BokehOrb({
    this.left,
    this.right,
    this.top,
    this.bottom,
    required this.size,
    required this.color,
  });

  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}

class _PulseRing extends StatelessWidget {
  const _PulseRing({
    required this.size,
    required this.opacity,
  });

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: opacity),
          width: 2.2,
        ),
      ),
    );
  }
}

class _FloatingPhotoCard extends StatelessWidget {
  const _FloatingPhotoCard({
    this.left,
    this.right,
    this.top,
    this.bottom,
    required this.angle,
    required this.icon,
    required this.label,
    required this.colors,
  });

  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final double angle;
  final IconData icon;
  final String label;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: Transform.rotate(
        angle: angle,
        child: Container(
          width: 72,
          padding: const EdgeInsets.fromLTRB(5, 5, 5, 9),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.16),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 62,
                height: 46,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF1A1633),
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CameraLogoPainter extends CustomPainter {
  const _CameraLogoPainter({required this.rotation});

  final double rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + 4);

    // Camera body gradient
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: 76, height: 54),
      const Radius.circular(14),
    );
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          PhotoraColors.royalIndigo,
          PhotoraColors.lotusPink,
          PhotoraColors.saffron,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bodyRect.outerRect);

    // Viewfinder bump
    final topBump = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width / 2, center.dy - 30),
        width: 30,
        height: 16,
      ),
      const Radius.circular(6),
    );

    canvas.drawRRect(topBump, bodyPaint);
    canvas.drawRRect(bodyRect, bodyPaint);

    // Flash dot
    final flashPaint = Paint()..color = PhotoraColors.marigold;
    canvas.drawCircle(Offset(center.dx + 24, center.dy - 14), 4.2, flashPaint);

    // Outer white lens ring
    final outerLensPaint = Paint()..color = Colors.white;
    canvas.drawCircle(center, 18.5, outerLensPaint);

    // Inner lens dark circle
    final innerLensPaint = Paint()..color = const Color(0xFF1A1633);
    canvas.drawCircle(center, 13.5, innerLensPaint);

    // Rotating subtle aperture blades / arc
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    final bladePaint = Paint()
      ..color = PhotoraColors.peacockTeal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 6; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset.zero, radius: 9.0),
        i * (math.pi / 3),
        math.pi / 5,
        false,
        bladePaint,
      );
    }
    canvas.restore();

    // Lens glass glint
    final glintPaint = Paint()..color = Colors.white.withValues(alpha: 0.9);
    canvas.drawCircle(Offset(center.dx - 4.5, center.dy - 4.5), 2.8, glintPaint);
  }

  @override
  bool shouldRepaint(covariant _CameraLogoPainter oldDelegate) {
    return oldDelegate.rotation != rotation;
  }
}
