import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../theme/app_theme.dart';

class MagicalLoadingIndicator extends StatefulWidget {
  const MagicalLoadingIndicator({super.key});

  @override
  State<MagicalLoadingIndicator> createState() =>
      _MagicalLoadingIndicatorState();
}

class _MagicalLoadingIndicatorState extends State<MagicalLoadingIndicator>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _scaleController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer rotating ring
          AnimatedBuilder(
            animation: _rotationController,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationController.value * 2 * math.pi,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.goldHighlight.withAlpha(77),
                      width: 2,
                    ),
                  ),
                  child: CustomPaint(
                    painter: MagicalRingPainter(_rotationController.value),
                  ),
                ),
              );
            },
          ),

          // Inner pulsing circle
          AnimatedBuilder(
            animation: _scaleController,
            builder: (context, child) {
              return Transform.scale(
                scale: 0.5 + (_scaleController.value * 0.3),
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.goldHighlight,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.goldHighlight.withAlpha(153),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class MagicalRingPainter extends CustomPainter {
  final double animationValue;

  MagicalRingPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    for (int i = 0; i < 8; i++) {
      final angle = (i / 8) * 2 * math.pi + (animationValue * 2 * math.pi);
      final x = center.dx + radius * 0.8 * math.cos(angle);
      final y = center.dy + radius * 0.8 * math.sin(angle);

      final paint = Paint()
        ..color = AppTheme.goldHighlight.withOpacity(
          0.8 * (1.0 - (i / 8)),
        )
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(x, y), 3, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
