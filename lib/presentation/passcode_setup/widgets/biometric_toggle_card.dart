import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BiometricToggleCard extends StatelessWidget {
  final bool isEnabled;
  final Function(bool) onToggle;
  final bool isAvailable;

  const BiometricToggleCard({
    super.key,
    required this.isEnabled,
    required this.onToggle,
    required this.isAvailable,
  });

  @override
  Widget build(BuildContext context) {
    if (!isAvailable) return const SizedBox.shrink();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowDark,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              color: AppTheme.accentPurple.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: _getBiometricIcon(),
                color: AppTheme.accentPurple,
                size: 24,
              ),
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getBiometricTitle(),
                  style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Quick and secure access to your wallet',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          _buildToggleSwitch(),
        ],
      ),
    );
  }

  Widget _buildToggleSwitch() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onToggle(!isEnabled);
        },
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 12.w,
          height: 6.h,
          decoration: BoxDecoration(
            color: isEnabled
                ? AppTheme.goldHighlight.withValues(alpha: 0.3)
                : AppTheme.borderSubtle,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isEnabled ? AppTheme.goldHighlight : AppTheme.borderSubtle,
              width: 2,
            ),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 300),
            alignment: isEnabled ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 5.w,
              height: 5.w,
              margin: EdgeInsets.all(0.5.w),
              decoration: BoxDecoration(
                color:
                    isEnabled ? AppTheme.goldHighlight : AppTheme.textSecondary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getBiometricIcon() {
    if (Platform.isIOS) {
      return 'face_retouching_natural'; // Face ID icon
    } else {
      return 'fingerprint'; // Fingerprint icon for Android
    }
  }

  String _getBiometricTitle() {
    if (Platform.isIOS) {
      return 'Enable Face/Touch ID';
    } else {
      return 'Enable Fingerprint';
    }
  }
}
