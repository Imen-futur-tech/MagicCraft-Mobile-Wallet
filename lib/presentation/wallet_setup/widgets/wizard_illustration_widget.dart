import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class WizardIllustrationWidget extends StatefulWidget {
  const WizardIllustrationWidget({super.key});

  @override
  State<WizardIllustrationWidget> createState() =>
      _WizardIllustrationWidgetState();
}

class _WizardIllustrationWidgetState extends State<WizardIllustrationWidget>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late AnimationController _floatController;
  late Animation<double> _glowAnimation;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    _floatAnimation = Tween<double>(
      begin: -5,
      end: 5,
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _glowController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30.h,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background magical circle
          AnimatedBuilder(
            animation: _glowAnimation,
            builder: (context, child) {
              return Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.accentPurple
                          .withValues(alpha: _glowAnimation.value * 0.3),
                      AppTheme.goldHighlight
                          .withValues(alpha: _glowAnimation.value * 0.1),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.7, 1.0],
                  ),
                ),
              );
            },
          ),

          // Floating spellbook illustration
          AnimatedBuilder(
            animation: _floatAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _floatAnimation.value),
                child: Container(
                  width: 25.w,
                  height: 25.w,
                  decoration: BoxDecoration(
                    color: AppTheme.darkTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.goldHighlight.withValues(alpha: 0.5),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.goldHighlight.withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Book pages effect
                      Positioned(
                        top: 2,
                        right: 2,
                        child: Container(
                          width: 20.w,
                          height: 20.w,
                          decoration: BoxDecoration(
                            color:
                                AppTheme.textSecondary.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      // Main book icon
                      Center(
                        child: CustomIconWidget(
                          iconName: 'menu_book',
                          color: AppTheme.goldHighlight,
                          size: 12.w,
                        ),
                      ),

                      // Magical sparkles
                      Positioned(
                        top: 1.w,
                        right: 1.w,
                        child: CustomIconWidget(
                          iconName: 'auto_awesome',
                          color: AppTheme.goldHighlight,
                          size: 3.w,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // Floating magical elements
          Positioned(
            top: 5.h,
            left: 15.w,
            child: AnimatedBuilder(
              animation: _glowController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _glowController.value * 2 * 3.14159,
                  child: CustomIconWidget(
                    iconName: 'stars',
                    color: AppTheme.accentPurple
                        .withValues(alpha: _glowAnimation.value),
                    size: 4.w,
                  ),
                );
              },
            ),
          ),

          Positioned(
            bottom: 8.h,
            right: 20.w,
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, -_floatAnimation.value),
                  child: CustomIconWidget(
                    iconName: 'auto_awesome',
                    color: AppTheme.goldHighlight.withValues(alpha: 0.7),
                    size: 3.w,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
