import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import './transaction_item_widget.dart';

class RecentTransactionsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;
  final VoidCallback? onViewAll;

  const RecentTransactionsWidget({
    super.key,
    required this.transactions,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Transactions',
                style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (onViewAll != null)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      onViewAll!();
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                      child: Text(
                        'View All',
                        style:
                            AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                          color: AppTheme.accentPurple,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 2.h),
          transactions.isEmpty
              ? _buildEmptyState()
              : Column(
                  children: transactions
                      .take(5)
                      .map((transaction) => TransactionItemWidget(
                            transaction: transaction,
                            onTap: () =>
                                _openTransactionExplorer(context, transaction),
                            onLongPress: () =>
                                _showTransactionMenu(context, transaction),
                          ))
                      .toList(),
                ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppTheme.secondaryBackgroundDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 16.w,
            height: 16.w,
            decoration: BoxDecoration(
              color: AppTheme.accentPurple.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8.w),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: 'history',
                color: AppTheme.accentPurple,
                size: 8.w,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'No Transactions Yet',
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Your transaction history will appear here once you start using your wallet.',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _openTransactionExplorer(
      BuildContext context, Map<String, dynamic> transaction) {
    final String? hash = transaction['hash'] as String?;
    final String network = transaction['network'] as String? ?? 'ethereum';

    if (hash == null) return;

    String explorerUrl;
    switch (network.toLowerCase()) {
      case 'bsc':
      case 'binance':
        explorerUrl = 'https://bscscan.com/tx/$hash';
        break;
      case 'polygon':
        explorerUrl = 'https://polygonscan.com/tx/$hash';
        break;
      case 'ethereum':
      default:
        explorerUrl = 'https://etherscan.io/tx/$hash';
        break;
    }

    // Show dialog with explorer link
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Transaction Details',
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hash:',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            SizedBox(height: 0.5.h),
            Text(
              hash,
              style: AppTheme.dataTextStyle(
                isDark: true,
                fontSize: 12,
              ).copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Network: ${network.toUpperCase()}',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Open URL in browser
              // launch(explorerUrl);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.goldHighlight,
              foregroundColor: AppTheme.primaryBackgroundDark,
            ),
            child: Text(
              'View on Explorer',
              style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                color: AppTheme.primaryBackgroundDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTransactionMenu(
      BuildContext context, Map<String, dynamic> transaction) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppTheme.secondaryBackgroundDark,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.all(5.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'Transaction Options',
              style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            _buildMenuOption(
              context,
              'View on Explorer',
              'open_in_new',
              () {
                Navigator.pop(context);
                _openTransactionExplorer(context, transaction);
              },
            ),
            _buildMenuOption(
              context,
              'Copy Hash',
              'content_copy',
              () {
                Navigator.pop(context);
                final String? hash = transaction['hash'] as String?;
                if (hash != null) {
                  Clipboard.setData(ClipboardData(text: hash));
                  // Show success message
                }
              },
            ),
            _buildMenuOption(
              context,
              'Share Transaction',
              'share',
              () {
                Navigator.pop(context);
                // TODO: Implement share functionality
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOption(
    BuildContext context,
    String title,
    String iconName,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(4.w),
          margin: EdgeInsets.only(bottom: 2.h),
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
              CustomIconWidget(
                iconName: iconName,
                color: AppTheme.textSecondary,
                size: 5.w,
              ),
              SizedBox(width: 3.w),
              Text(
                title,
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
