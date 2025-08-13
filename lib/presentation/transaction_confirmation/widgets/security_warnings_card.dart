import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class SecurityWarningsCard extends StatelessWidget {
  const SecurityWarningsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        color: AppTheme.secondaryBackgroundDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.warningAmber.withAlpha(77),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.warningAmber.withAlpha(26),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.warningAmber.withAlpha(51),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.security,
                  color: AppTheme.warningAmber,
                  size: 20,
                ),
              ),
              SizedBox(width: 3.w),
              Text(
                'Security Notice',
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Warning Messages
          _buildWarningItem(
            Icons.warning_amber_outlined,
            'Transaction Irreversibility',
            'Once confirmed, this transaction cannot be canceled or reversed. Please verify all details carefully.',
            AppTheme.errorRed,
          ),

          SizedBox(height: 2.h),

          _buildWarningItem(
            Icons.account_balance_wallet_outlined,
            'Recipient Address',
            'Ensure the recipient address is correct. Sending to wrong address will result in permanent loss of funds.',
            AppTheme.warningAmber,
          ),

          SizedBox(height: 2.h),

          _buildWarningItem(
            Icons.gas_meter_outlined,
            'Network Fees',
            'Gas fees are required for transaction processing and are non-refundable even if transaction fails.',
            AppTheme.accentPurple,
          ),

          SizedBox(height: 3.h),

          // Confirmation Requirements
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.primaryBackgroundDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.borderSubtle,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppTheme.goldHighlight.withAlpha(51),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    Icons.fingerprint,
                    color: AppTheme.goldHighlight,
                    size: 16,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    'Biometric or PIN authentication required',
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningItem(
    IconData icon,
    String title,
    String description,
    Color accentColor,
  ) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryBackgroundDark.withAlpha(128),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: accentColor.withAlpha(77),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: accentColor.withAlpha(51),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              color: accentColor,
              size: 16,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}