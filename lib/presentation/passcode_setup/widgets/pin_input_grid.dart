import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PinInputGrid extends StatelessWidget {
  final Function(String) onKeyPressed;
  final VoidCallback? onDeletePressed;
  final bool isEnabled;

  const PinInputGrid({
    super.key,
    required this.onKeyPressed,
    this.onDeletePressed,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          _buildNumberRow(['1', '2', '3']),
          SizedBox(height: 2.h),
          _buildNumberRow(['4', '5', '6']),
          SizedBox(height: 2.h),
          _buildNumberRow(['7', '8', '9']),
          SizedBox(height: 2.h),
          _buildBottomRow(),
        ],
      ),
    );
  }

  Widget _buildNumberRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((number) => _buildKeyButton(number)).toList(),
    );
  }

  Widget _buildBottomRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(width: 18.w, height: 18.w), // Empty space
        _buildKeyButton('0'),
        _buildDeleteButton(),
      ],
    );
  }

  Widget _buildKeyButton(String number) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isEnabled
            ? () {
                HapticFeedback.lightImpact();
                onKeyPressed(number);
              }
            : null,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 18.w,
          height: 18.w,
          decoration: BoxDecoration(
            color: AppTheme.darkTheme.colorScheme.secondaryContainer
                .withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.goldHighlight.withValues(alpha: 0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.goldHighlight.withValues(alpha: 0.1),
                blurRadius: 8,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Center(
            child: Text(
              number,
              style: AppTheme.darkTheme.textTheme.headlineMedium?.copyWith(
                color: AppTheme.goldHighlight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isEnabled && onDeletePressed != null
            ? () {
                HapticFeedback.lightImpact();
                onDeletePressed!();
              }
            : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 18.w,
          height: 18.w,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: 'backspace',
              color: isEnabled
                  ? AppTheme.textSecondary
                  : AppTheme.textSecondary.withValues(alpha: 0.5),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
