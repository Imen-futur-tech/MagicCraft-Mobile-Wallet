import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TrustSignalsWidget extends StatelessWidget {
  const TrustSignalsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Main tagline
          Text(
            'Your keys, your crypto',
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.goldHighlight,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),

          // Trust indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTrustIndicator(
                icon: 'verified_user',
                label: 'Open Source',
                color: AppTheme.successGreen,
              ),
              _buildTrustIndicator(
                icon: 'security',
                label: 'Self Custody',
                color: AppTheme.accentPurple,
              ),
              _buildTrustIndicator(
                icon: 'verified',
                label: 'Blockchain Verified',
                color: AppTheme.goldHighlight,
              ),
            ],
          ),
          SizedBox(height: 2.h),

          // Security message
          Text(
            'Your private keys are stored securely on your device and never leave it. You have complete control over your digital assets.',
            style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTrustIndicator({
    required String icon,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: icon,
              color: color,
              size: 5.w,
            ),
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          label,
          style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
