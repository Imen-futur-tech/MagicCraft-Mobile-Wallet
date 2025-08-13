import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class MagicalContinueButton extends StatefulWidget {
  final bool isEnabled;
  final VoidCallback? onPressed;
  final String text;
  final bool isLoading;

  const MagicalContinueButton({
    super.key,
    required this.isEnabled,
    this.onPressed,
    this.text = 'Continue',
    this.isLoading = false,
  });

  @override
  State<MagicalContinueButton> createState() => _MagicalContinueButtonState();
}

class _MagicalContinueButtonState extends State<MagicalContinueButton>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late AnimationController _pulseController;
  late Animation<double> _glowAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    if (widget.isEnabled) {
      _glowController.repeat(reverse: true);
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(MagicalContinueButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isEnabled != oldWidget.isEnabled) {
      if (widget.isEnabled) {
        _glowController.repeat(reverse: true);
        _pulseController.repeat(reverse: true);
      } else {
        _glowController.stop();
        _pulseController.stop();
      }
    }
  }

  @override
  void dispose() {
    _glowController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 6.w),
      child: AnimatedBuilder(
        animation: Listenable.merge([_glowAnimation, _pulseAnimation]),
        builder: (context, child) {
          return Transform.scale(
            scale: widget.isEnabled ? _pulseAnimation.value : 1.0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: widget.isEnabled
                    ? [
                        BoxShadow(
                          color: AppTheme.goldHighlight.withValues(
                            alpha: 0.4 * _glowAnimation.value,
                          ),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                        BoxShadow(
                          color: AppTheme.goldHighlight.withValues(
                            alpha: 0.2 * _glowAnimation.value,
                          ),
                          blurRadius: 40,
                          spreadRadius: 4,
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.isEnabled && !widget.isLoading
                      ? () {
                          HapticFeedback.mediumImpact();
                          widget.onPressed?.call();
                        }
                      : null,
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 7.h,
                    decoration: BoxDecoration(
                      gradient: widget.isEnabled
                          ? LinearGradient(
                              colors: [
                                AppTheme.goldHighlight,
                                AppTheme.goldHighlight.withValues(alpha: 0.8),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : LinearGradient(
                              colors: [
                                AppTheme.borderSubtle,
                                AppTheme.borderSubtle.withValues(alpha: 0.8),
                              ],
                            ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: widget.isEnabled
                            ? AppTheme.goldHighlight.withValues(alpha: 0.5)
                            : AppTheme.borderSubtle,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: widget.isLoading
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  widget.isEnabled
                                      ? AppTheme.primaryBackgroundDark
                                      : AppTheme.textSecondary,
                                ),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  widget.text,
                                  style: AppTheme
                                      .darkTheme.textTheme.titleMedium
                                      ?.copyWith(
                                    color: widget.isEnabled
                                        ? AppTheme.primaryBackgroundDark
                                        : AppTheme.textSecondary,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                if (widget.isEnabled) ...[
                                  SizedBox(width: 2.w),
                                  CustomIconWidget(
                                    iconName: 'arrow_forward',
                                    color: AppTheme.primaryBackgroundDark,
                                    size: 20,
                                  ),
                                ],
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
