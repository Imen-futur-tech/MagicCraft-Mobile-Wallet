import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class VerificationChallengeCard extends StatefulWidget {
  final int wordPosition;
  final String? selectedWord;
  final bool showShakeAnimation;

  const VerificationChallengeCard({
    super.key,
    required this.wordPosition,
    this.selectedWord,
    this.showShakeAnimation = false,
  });

  @override
  State<VerificationChallengeCard> createState() =>
      _VerificationChallengeCardState();
}

class _VerificationChallengeCardState extends State<VerificationChallengeCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _shakeController,
      curve: Curves.elasticIn,
    ));
  }

  @override
  void didUpdateWidget(VerificationChallengeCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showShakeAnimation && !oldWidget.showShakeAnimation) {
      _shakeController.forward().then((_) {
        _shakeController.reset();
      });
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        final shakeOffset = widget.showShakeAnimation
            ? ((_shakeAnimation.value * 4) * (1 - _shakeAnimation.value)) * 10
            : 0.0;

        return Transform.translate(
          offset: Offset(shakeOffset, 0),
          child: Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.showShakeAnimation
                    ? AppTheme.errorRed
                    : AppTheme.borderSubtle,
                width: widget.showShakeAnimation ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.shadowDark,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'auto_awesome',
                      color: AppTheme.goldHighlight,
                      size: 24,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Verification Challenge',
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.goldHighlight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                Text(
                  'Select word #${widget.wordPosition}',
                  style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                if (widget.selectedWord != null) ...[
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                    decoration: BoxDecoration(
                      color: AppTheme.goldHighlight.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.goldHighlight.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Selected: ${widget.selectedWord}',
                      style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                        color: AppTheme.goldHighlight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ] else ...[
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                    decoration: BoxDecoration(
                      color: AppTheme.borderSubtle.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.borderSubtle,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Choose from options below',
                      style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
