import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class TransactionStatusOverlay extends StatelessWidget {
  final String status; // 'pending', 'success', 'failed'
  final String? transactionHash;
  final VoidCallback onClose;
  final VoidCallback onViewInWallet;

  const TransactionStatusOverlay({
    super.key,
    required this.status,
    this.transactionHash,
    required this.onClose,
    required this.onViewInWallet,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.overlayDark,
      child: SafeArea(
        child: Center(
          child: Container(
            margin: EdgeInsets.all(6.w),
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _getStatusColor().withAlpha(77),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: _getStatusColor().withAlpha(51),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Status Icon and Animation
                _buildStatusIcon(),

                SizedBox(height: 3.h),

                // Status Title
                Text(
                  _getStatusTitle(),
                  style: GoogleFonts.inter(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: _getStatusColor(),
                  ),
                ).animate().scale(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.elasticOut,
                    ),

                SizedBox(height: 1.h),

                // Status Description
                Text(
                  _getStatusDescription(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ).animate().fadeIn(
                      delay: const Duration(milliseconds: 300),
                    ),

                if (status != 'pending') ...[
                  SizedBox(height: 4.h),

                  // Transaction Hash (for success/failed)
                  if (transactionHash != null) _buildTransactionHashSection(),

                  SizedBox(height: 4.h),

                  // Action Buttons
                  _buildActionButtons(),
                ] else ...[
                  SizedBox(height: 4.h),

                  // Pending status info
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBackgroundDark.withAlpha(128),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.borderSubtle,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: AppTheme.accentPurple,
                          size: 20,
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Text(
                            'This may take a few moments depending on network congestion.',
                            style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          )
              .animate()
              .scale(
                begin: const Offset(0.8, 0.8),
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOut,
              )
              .fadeIn(),
        ),
      ),
    );
  }

  Widget _buildStatusIcon() {
    Widget icon;
    Color color = _getStatusColor();

    switch (status) {
      case 'pending':
        icon = SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                color: color,
                strokeWidth: 4,
              )
                  .animate()
                  .rotate(
                    duration: const Duration(seconds: 2),
                  )
                  .repeat(),
              Icon(
                Icons.hourglass_empty,
                color: color,
                size: 40,
              ),
            ],
          ),
        );
        break;
      case 'success':
        icon = Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withAlpha(51),
          ),
          child: Icon(
            Icons.check_circle,
            color: color,
            size: 50,
          ),
        ).animate().scale(
              begin: const Offset(0, 0),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
            );
        break;
      case 'failed':
        icon = Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withAlpha(51),
          ),
          child: Icon(
            Icons.error,
            color: color,
            size: 50,
          ),
        ).animate().shake(
              duration: const Duration(milliseconds: 600),
            );
        break;
      default:
        icon = Container();
    }

    return icon;
  }

  Widget _buildTransactionHashSection() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryBackgroundDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Transaction Hash',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${transactionHash?.substring(0, 20)}...',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 12.sp,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  if (transactionHash != null) {
                    Clipboard.setData(ClipboardData(text: transactionHash!));
                    HapticFeedback.lightImpact();
                  }
                },
                icon: Icon(
                  Icons.copy,
                  color: AppTheme.goldHighlight,
                  size: 18,
                ),
                tooltip: 'Copy Hash',
              ),
              IconButton(
                onPressed: () {
                  // Open explorer
                  HapticFeedback.lightImpact();
                },
                icon: Icon(
                  Icons.open_in_new,
                  color: AppTheme.accentPurple,
                  size: 18,
                ),
                tooltip: 'View on Explorer',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        if (status == 'success') ...[
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                onViewInWallet();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.goldHighlight,
                foregroundColor: AppTheme.primaryBackgroundDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'View in Wallet',
                style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(height: 2.h),
        ],
        SizedBox(
          width: double.infinity,
          height: 50,
          child: TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              onClose();
            },
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: AppTheme.borderSubtle,
                  width: 1,
                ),
              ),
            ),
            child: Text(
              status == 'success'
                  ? 'Close'
                  : status == 'failed'
                      ? 'Try Again'
                      : 'Dismiss',
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case 'pending':
        return AppTheme.warningAmber;
      case 'success':
        return AppTheme.successGreen;
      case 'failed':
        return AppTheme.errorRed;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getStatusTitle() {
    switch (status) {
      case 'pending':
        return 'Processing Transaction';
      case 'success':
        return 'Transaction Successful';
      case 'failed':
        return 'Transaction Failed';
      default:
        return 'Transaction Status';
    }
  }

  String _getStatusDescription() {
    switch (status) {
      case 'pending':
        return 'Your transaction is being processed on the blockchain network. Please wait...';
      case 'success':
        return 'Your transaction has been successfully confirmed on the blockchain.';
      case 'failed':
        return 'Your transaction failed to process. Please check your balance and try again.';
      default:
        return 'Transaction status unknown.';
    }
  }
}

extension on Animate {
  repeat() {}
}
