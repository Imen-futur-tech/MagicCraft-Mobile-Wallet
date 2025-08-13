import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class TransactionSummaryCard extends StatelessWidget {
  final Map<String, dynamic> transactionData;

  const TransactionSummaryCard({
    super.key,
    required this.transactionData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        color: AppTheme.secondaryBackgroundDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.accentPurple.withAlpha(77),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentPurple.withAlpha(26),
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
                  color: AppTheme.goldHighlight.withAlpha(51),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.send_outlined,
                  color: AppTheme.goldHighlight,
                  size: 20,
                ),
              ),
              SizedBox(width: 3.w),
              Text(
                'Transaction Summary',
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),

          SizedBox(height: 4.h),

          // Recipient Address
          _buildSectionTitle('To Address'),
          SizedBox(height: 1.h),
          _buildAddressRow(),

          SizedBox(height: 3.h),

          // Network
          _buildSectionTitle('Network'),
          SizedBox(height: 1.h),
          _buildNetworkRow(),

          SizedBox(height: 3.h),

          // Amount Details
          _buildSectionTitle('Amount Details'),
          SizedBox(height: 1.h),
          _buildAmountDetails(),

          SizedBox(height: 3.h),

          // Transaction Hash Preview
          _buildSectionTitle('Transaction Hash Preview'),
          SizedBox(height: 1.h),
          _buildHashPreview(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppTheme.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildAddressRow() {
    return Container(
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
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              color: AppTheme.accentPurple.withAlpha(51),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.account_balance_wallet_outlined,
              color: AppTheme.accentPurple,
              size: 16,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transactionData['recipientShortAddress'] ?? 'Unknown Address',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textPrimary,
                  ),
                ),
                Text(
                  'Tap to view full address',
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _showFullAddress(),
            icon: Icon(
              Icons.fullscreen,
              color: AppTheme.goldHighlight,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkRow() {
    return Container(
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
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                transactionData['networkIcon'] ?? '',
                width: 8.w,
                height: 8.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppTheme.accentPurple.withAlpha(51),
                    child: Icon(
                      Icons.link,
                      color: AppTheme.accentPurple,
                      size: 16,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Text(
            transactionData['network'] ?? 'Unknown Network',
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimary,
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
            decoration: BoxDecoration(
              color: AppTheme.successGreen.withAlpha(51),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'CONNECTED',
              style: GoogleFonts.inter(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: AppTheme.successGreen,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountDetails() {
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
        children: [
          // Send Amount
          _buildAmountRow(
            'Send Amount',
            '${transactionData['sendAmount']} ${transactionData['sendSymbol']}',
            transactionData['sendUsdValue'] ?? '',
            AppTheme.textPrimary,
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 2.h),
            child: Divider(
              color: AppTheme.borderSubtle,
              height: 1,
            ),
          ),

          // Gas Fee
          _buildAmountRow(
            'Network Fee (Gas)',
            '${transactionData['gasEstimate']} ${transactionData['gasSymbol']}',
            transactionData['gasUsdValue'] ?? '',
            AppTheme.warningAmber,
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 2.h),
            child: Divider(
              color: AppTheme.borderSubtle,
              height: 1,
            ),
          ),

          // Total
          _buildAmountRow(
            'Total Cost',
            '${transactionData['totalAmount']} ${transactionData['totalSymbol']}',
            transactionData['totalUsdValue'] ?? '',
            AppTheme.goldHighlight,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildAmountRow(
    String label,
    String amount,
    String usdValue,
    Color amountColor, {
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: isTotal ? 16.sp : 14.sp,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            color: AppTheme.textSecondary,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              amount,
              style: GoogleFonts.jetBrainsMono(
                fontSize: isTotal ? 16.sp : 14.sp,
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
                color: amountColor,
              ),
            ),
            if (usdValue.isNotEmpty)
              Text(
                usdValue,
                style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  color: AppTheme.textSecondary,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildHashPreview() {
    final hash = transactionData['transactionHash'] ?? '';
    final shortHash = hash.length > 20 ? '${hash.substring(0, 20)}...' : hash;

    return Container(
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
          Icon(
            Icons.tag,
            color: AppTheme.accentPurple,
            size: 16,
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: Text(
              shortHash,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 12.sp,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          IconButton(
            onPressed: () => _copyToClipboard(hash, 'Transaction hash copied'),
            icon: Icon(
              Icons.copy,
              color: AppTheme.goldHighlight,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }

  void _showFullAddress() {
    // This would show a modal with the full address
    HapticFeedback.lightImpact();
  }

  void _copyToClipboard(String text, String message) {
    Clipboard.setData(ClipboardData(text: text));
    HapticFeedback.lightImpact();
    // Show toast notification
  }
}