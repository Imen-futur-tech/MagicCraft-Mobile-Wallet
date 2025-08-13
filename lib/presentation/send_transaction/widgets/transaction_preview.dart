import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class TransactionPreview extends StatelessWidget {
  final String recipientAddress;
  final String amount;
  final String selectedAsset;
  final double gasPrice;
  final double estimatedGas;
  final Map<String, dynamic> assetData;
  final String currentNetwork;

  const TransactionPreview({
    super.key,
    required this.recipientAddress,
    required this.amount,
    required this.selectedAsset,
    required this.gasPrice,
    required this.estimatedGas,
    required this.assetData,
    required this.currentNetwork,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.goldHighlight.withValues(alpha: 0.1),
            AppTheme.accentPurple.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.goldHighlight.withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.goldHighlight.withValues(alpha: 0.2),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: AppTheme.goldHighlight.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CustomIconWidget(
                    iconName: 'receipt_long',
                    color: AppTheme.goldHighlight,
                    size: 20,
                  ),
                ),
                SizedBox(width: 3.w),
                Text(
                  'Transaction Preview',
                  style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
            _buildPreviewItem(
              'To',
              _formatAddress(recipientAddress),
              showCopy: true,
              copyValue: recipientAddress,
            ),
            _buildDivider(),
            _buildPreviewItem(
              'Amount',
              '$amount ${_getAssetSymbol()}',
              subtitle: '≈ \$${_getUSDValue()}',
            ),
            _buildDivider(),
            _buildPreviewItem(
              'Network Fee',
              '${_getGasFee()} ${_getNativeSymbol()}',
              subtitle: '≈ \$${_getGasFeeUSD()}',
            ),
            _buildDivider(),
            _buildPreviewItem(
              'Total Cost',
              '${_getTotalCost()} ${_getDisplaySymbol()}',
              subtitle: '≈ \$${_getTotalCostUSD()}',
              isTotal: true,
            ),
            SizedBox(height: 2.h),
            _buildNetworkInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewItem(
    String label,
    String value, {
    String? subtitle,
    bool showCopy = false,
    String? copyValue,
    bool isTotal = false,
  }) {
    return Builder(
      builder: (context) => Padding(
        padding: EdgeInsets.symmetric(vertical: 1.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Text(
                label,
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Text(
                          value,
                          style:
                              AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                            color: isTotal
                                ? AppTheme.goldHighlight
                                : AppTheme.textPrimary,
                            fontWeight:
                                isTotal ? FontWeight.w700 : FontWeight.w600,
                            fontFamily: showCopy ? 'JetBrainsMono' : null,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                      if (showCopy) ...[
                        SizedBox(width: 2.w),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              Clipboard.setData(
                                  ClipboardData(text: copyValue ?? value));
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text('Address copied to clipboard'),
                                  backgroundColor: AppTheme.successGreen,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(4),
                            child: Padding(
                              padding: EdgeInsets.all(1.w),
                              child: CustomIconWidget(
                                iconName: 'content_copy',
                                color: AppTheme.textSecondary,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: 0.5.h),
                    Text(
                      subtitle,
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      margin: EdgeInsets.symmetric(vertical: 1.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppTheme.borderSubtle.withValues(alpha: 0.5),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkInfo() {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryBackgroundDark.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.borderSubtle.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              color: _getNetworkColor().withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(4.w),
            ),
            child: Center(
              child: Text(
                _getNetworkSymbol(),
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: _getNetworkColor(),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentNetwork,
                  style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Gas Price: ${gasPrice.toStringAsFixed(1)} Gwei',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatAddress(String address) {
    if (address.length <= 10) return address;
    return '${address.substring(0, 6)}...${address.substring(address.length - 4)}';
  }

  String _getAssetSymbol() {
    switch (selectedAsset) {
      case 'native':
        return _getNativeSymbol();
      case 'mcrt':
        return 'MCRT';
      default:
        return 'TOKEN';
    }
  }

  String _getNativeSymbol() {
    switch (currentNetwork.toLowerCase()) {
      case 'ethereum':
        return 'ETH';
      case 'polygon':
        return 'MATIC';
      case 'bsc':
        return 'BNB';
      default:
        return 'ETH';
    }
  }

  String _getNetworkSymbol() {
    switch (currentNetwork.toLowerCase()) {
      case 'ethereum':
        return 'E';
      case 'polygon':
        return 'P';
      case 'bsc':
        return 'B';
      default:
        return 'N';
    }
  }

  Color _getNetworkColor() {
    switch (currentNetwork.toLowerCase()) {
      case 'ethereum':
        return const Color(0xFF627EEA);
      case 'polygon':
        return const Color(0xFF8247E5);
      case 'bsc':
        return const Color(0xFFF3BA2F);
      default:
        return AppTheme.accentPurple;
    }
  }

  String _getUSDValue() {
    final amountValue = double.tryParse(amount) ?? 0.0;
    final price =
        double.tryParse(assetData[selectedAsset]?['usdPrice'] ?? '0') ?? 0.0;
    final usdValue = amountValue * price;
    return usdValue.toStringAsFixed(2);
  }

  String _getGasFee() {
    final gasFee =
        (gasPrice * estimatedGas) / 1000000000; // Convert from Gwei to ETH
    return gasFee.toStringAsFixed(6);
  }

  String _getGasFeeUSD() {
    final gasFee = (gasPrice * estimatedGas) / 1000000000;
    final nativePrice =
        double.tryParse(assetData['native']?['usdPrice'] ?? '0') ?? 0.0;
    final usdValue = gasFee * nativePrice;
    return usdValue.toStringAsFixed(2);
  }

  String _getTotalCost() {
    final amountValue = double.tryParse(amount) ?? 0.0;
    final gasFee = (gasPrice * estimatedGas) / 1000000000;

    if (selectedAsset == 'native') {
      return (amountValue + gasFee).toStringAsFixed(6);
    } else {
      return amount; // For tokens, only show token amount as gas is paid separately
    }
  }

  String _getDisplaySymbol() {
    return selectedAsset == 'native' ? _getNativeSymbol() : _getAssetSymbol();
  }

  String _getTotalCostUSD() {
    final amountValue = double.tryParse(amount) ?? 0.0;
    final gasFee = (gasPrice * estimatedGas) / 1000000000;

    final assetPrice =
        double.tryParse(assetData[selectedAsset]?['usdPrice'] ?? '0') ?? 0.0;
    final nativePrice =
        double.tryParse(assetData['native']?['usdPrice'] ?? '0') ?? 0.0;

    final amountUSD = amountValue * assetPrice;
    final gasFeeUSD = gasFee * nativePrice;

    return (amountUSD + gasFeeUSD).toStringAsFixed(2);
  }
}