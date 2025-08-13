import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TransactionItemWidget extends StatelessWidget {
  final Map<String, dynamic> transaction;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const TransactionItemWidget({
    super.key,
    required this.transaction,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final String type = transaction['type'] as String;
    final String amount = transaction['amount'] as String;
    final String timestamp = transaction['timestamp'] as String;
    final String status = transaction['status'] as String;
    final String? hash = transaction['hash'] as String?;
    final String? toAddress = transaction['toAddress'] as String?;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (onTap != null) {
              HapticFeedback.lightImpact();
              onTap!();
            }
          },
          onLongPress: () {
            if (onLongPress != null) {
              HapticFeedback.mediumImpact();
              onLongPress!();
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.borderSubtle,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                _buildTransactionIcon(type, status),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _getTransactionTitle(type, toAddress),
                              style: AppTheme.darkTheme.textTheme.titleSmall
                                  ?.copyWith(
                                color: AppTheme.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _buildStatusBadge(status),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        timestamp,
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      if (hash != null) ...[
                        SizedBox(height: 0.5.h),
                        Text(
                          '${hash.substring(0, 10)}...${hash.substring(hash.length - 8)}',
                          style: AppTheme.dataTextStyle(
                            isDark: true,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ).copyWith(
                            color:
                                AppTheme.textSecondary.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(width: 2.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${type == 'send' ? '-' : '+'}$amount',
                      style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                        color: type == 'send'
                            ? AppTheme.errorRed
                            : AppTheme.successGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    CustomIconWidget(
                      iconName: 'chevron_right',
                      color: AppTheme.textSecondary,
                      size: 4.w,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionIcon(String type, String status) {
    IconData iconData;
    Color iconColor;
    Color backgroundColor;

    switch (type) {
      case 'send':
        iconData = Icons.arrow_upward;
        iconColor = AppTheme.errorRed;
        backgroundColor = AppTheme.errorRed.withValues(alpha: 0.2);
        break;
      case 'receive':
        iconData = Icons.arrow_downward;
        iconColor = AppTheme.successGreen;
        backgroundColor = AppTheme.successGreen.withValues(alpha: 0.2);
        break;
      case 'swap':
        iconData = Icons.swap_horiz;
        iconColor = AppTheme.accentPurple;
        backgroundColor = AppTheme.accentPurple.withValues(alpha: 0.2);
        break;
      default:
        iconData = Icons.help_outline;
        iconColor = AppTheme.textSecondary;
        backgroundColor = AppTheme.textSecondary.withValues(alpha: 0.2);
    }

    if (status == 'pending') {
      iconColor = AppTheme.warningAmber;
      backgroundColor = AppTheme.warningAmber.withValues(alpha: 0.2);
    } else if (status == 'failed') {
      iconColor = AppTheme.errorRed;
      backgroundColor = AppTheme.errorRed.withValues(alpha: 0.2);
    }

    return Container(
      width: 10.w,
      height: 10.w,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(5.w),
        border: Border.all(
          color: iconColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Center(
        child: CustomIconWidget(
          iconName: iconData.codePoint.toString(),
          color: iconColor,
          size: 5.w,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color badgeColor;
    String statusText;

    switch (status) {
      case 'completed':
        badgeColor = AppTheme.successGreen;
        statusText = 'Completed';
        break;
      case 'pending':
        badgeColor = AppTheme.warningAmber;
        statusText = 'Pending';
        break;
      case 'failed':
        badgeColor = AppTheme.errorRed;
        statusText = 'Failed';
        break;
      default:
        badgeColor = AppTheme.textSecondary;
        statusText = 'Unknown';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: badgeColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        statusText,
        style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
          color: badgeColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _getTransactionTitle(String type, String? toAddress) {
    switch (type) {
      case 'send':
        return toAddress != null
            ? 'Sent to ${toAddress.substring(0, 6)}...${toAddress.substring(toAddress.length - 4)}'
            : 'Sent';
      case 'receive':
        return 'Received';
      case 'swap':
        return 'Token Swap';
      default:
        return 'Transaction';
    }
  }
}
