import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../main.dart';

class ParticleWaveBackground extends StatefulWidget {
  final Widget child;
  const ParticleWaveBackground({super.key, required this.child});

  @override
  State<ParticleWaveBackground> createState() => _ParticleWaveBackgroundState();
}

class _ParticleWaveBackgroundState extends State<ParticleWaveBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _WavePainter(
                  animationValue: _controller.value,
                  isDark: isDark,
                  primaryColor: AppColors.gold,
                ),
              );
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  final double animationValue;
  final bool isDark;
  final Color primaryColor;

  _WavePainter({
    required this.animationValue,
    required this.isDark,
    required this.primaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    final paint = Paint()
      ..color = primaryColor.withOpacity(isDark ? 0.06 : 0.09)
      ..style = PaintingStyle.fill;

    final path = Path();
    final yOffset = size.height * 0.72;
    final waveHeight = math.min(36.0, size.height * 0.08);
    final waveLength = size.width;
    const step = 4.0;

    path.moveTo(0, size.height);
    path.lineTo(0, yOffset);

    for (double i = 0; i <= size.width; i += step) {
      path.lineTo(
        i,
        yOffset +
            math.sin((i / waveLength * 2 * math.pi) + (animationValue * 2 * math.pi)) *
                waveHeight,
      );
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);

    // Second wave with offset phase
    final paint2 = Paint()
      ..color = primaryColor.withOpacity(isDark ? 0.035 : 0.055)
      ..style = PaintingStyle.fill;

    final path2 = Path();
    final yOffset2 = size.height * 0.78;

    path2.moveTo(0, size.height);
    path2.lineTo(0, yOffset2);

    for (double i = 0; i <= size.width; i += step) {
      path2.lineTo(
        i,
        yOffset2 +
            math.cos((i / waveLength * 2 * math.pi) + (animationValue * 2 * math.pi)) *
                waveHeight,
      );
    }

    path2.lineTo(size.width, size.height);
    path2.close();
    canvas.drawPath(path2, paint2);

    // Floating golden particles
    final random = math.Random(42);
    final particlePaint = Paint()
      ..color = primaryColor.withOpacity(isDark ? 0.14 : 0.2)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 28; i++) {
      final x = random.nextDouble() * size.width;
      final yBase = random.nextDouble() * size.height;
      final y = yBase + math.sin(animationValue * 2 * math.pi + i) * 10;
      canvas.drawCircle(Offset(x, y), 1.6, particlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.isDark != isDark;
  }
}
