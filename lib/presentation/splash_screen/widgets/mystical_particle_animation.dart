import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../theme/app_theme.dart';

class MysticalParticleAnimation extends StatefulWidget {
  final AnimationController controller;

  const MysticalParticleAnimation({
    super.key,
    required this.controller,
  });

  @override
  State<MysticalParticleAnimation> createState() =>
      _MysticalParticleAnimationState();
}

class _MysticalParticleAnimationState extends State<MysticalParticleAnimation>
    with SingleTickerProviderStateMixin {
  final List<Particle> _particles = [];
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animation = widget.controller;
    _generateParticles();
    _animation.addListener(() {
      setState(() {
        _updateParticles();
      });
    });
  }

  void _generateParticles() {
    final random = math.Random();
    for (int i = 0; i < 25; i++) {
      _particles.add(Particle(
        x: random.nextDouble() * 400,
        y: random.nextDouble() * 400,
        size: random.nextDouble() * 4 + 2,
        speed: random.nextDouble() * 2 + 0.5,
        angle: random.nextDouble() * 2 * math.pi,
        color: [
          AppTheme.goldHighlight,
          AppTheme.accentPurple,
          AppTheme.textSecondary,
        ][random.nextInt(3)],
        opacity: random.nextDouble() * 0.8 + 0.2,
      ));
    }
  }

  void _updateParticles() {
    for (final particle in _particles) {
      particle.update();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(400, 400),
      painter: ParticlePainter(_particles, _animation.value),
    );
  }
}

class Particle {
  double x;
  double y;
  final double size;
  final double speed;
  double angle;
  final Color color;
  final double opacity;
  double life = 1.0;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.angle,
    required this.color,
    required this.opacity,
  });

  void update() {
    x += math.cos(angle) * speed;
    y += math.sin(angle) * speed;

    // Create circular motion
    angle += 0.02;

    // Boundary wrap
    if (x < 0) x = 400;
    if (x > 400) x = 0;
    if (y < 0) y = 400;
    if (y > 400) y = 0;

    // Pulsing effect
    life = (life + 0.02) % 2.0;
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;

  ParticlePainter(this.particles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final paint = Paint()
        ..color = particle.color.withOpacity(
          particle.opacity *
              (1.0 - (particle.life - 1.0).abs()) *
              animationValue,
        )
        ..style = PaintingStyle.fill;

      final adjustedSize =
          particle.size * (1.0 + math.sin(particle.life * math.pi) * 0.3);

      canvas.drawCircle(
        Offset(particle.x, particle.y),
        adjustedSize,
        paint,
      );

      // Add glow effect
      final glowPaint = Paint()
        ..color = particle.color.withOpacity(
          particle.opacity * 0.3 * animationValue,
        )
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

      canvas.drawCircle(
        Offset(particle.x, particle.y),
        adjustedSize * 1.5,
        glowPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
