import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class AssetSelector extends StatelessWidget {
  final String selectedAsset;
  final Map<String, dynamic> assetData;
  final Function(String) onAssetChanged;
  final String currentNetwork;

  const AssetSelector({
    super.key,
    required this.selectedAsset,
    required this.assetData,
    required this.onAssetChanged,
    required this.currentNetwork,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Asset',
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.borderSubtle,
                width: 1,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.lightImpact();
                  _showAssetSelector(context);
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Row(
                    children: [
                      _buildAssetIcon(selectedAsset),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getAssetName(selectedAsset),
                              style: AppTheme.darkTheme.textTheme.titleMedium
                                  ?.copyWith(
                                color: AppTheme.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              'Balance: ${_getAssetBalance(selectedAsset)}',
                              style: AppTheme.darkTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CustomIconWidget(
                        iconName: 'keyboard_arrow_down',
                        color: AppTheme.textSecondary,
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssetIcon(String asset) {
    return Container(
      width: 12.w,
      height: 12.w,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.goldHighlight.withValues(alpha: 0.8),
            AppTheme.accentPurple.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(6.w),
        boxShadow: [
          BoxShadow(
            color: AppTheme.goldHighlight.withValues(alpha: 0.3),
            blurRadius: 8,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: Text(
          _getAssetSymbol(asset),
          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.primaryBackgroundDark,
            fontWeight: FontWeight.w700,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }

  String _getAssetName(String asset) {
    switch (asset) {
      case 'native':
        return _getNativeAssetName();
      case 'mcrt':
        return 'MagicCraft Token';
      default:
        return 'Unknown Asset';
    }
  }

  String _getNativeAssetName() {
    switch (currentNetwork.toLowerCase()) {
      case 'ethereum':
        return 'Ethereum';
      case 'polygon':
        return 'Polygon';
      case 'bsc':
        return 'Binance Smart Chain';
      default:
        return 'Native Token';
    }
  }

  String _getAssetSymbol(String asset) {
    switch (asset) {
      case 'native':
        return _getNativeSymbol();
      case 'mcrt':
        return 'MC';
      default:
        return '?';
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
        return 'N';
    }
  }

  String _getAssetBalance(String asset) {
    final balance = assetData[asset]?['balance'] ?? '0.0';
    final symbol = asset == 'native' ? _getNativeSymbol() : 'MCRT';
    return '$balance $symbol';
  }

  void _showAssetSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppTheme.secondaryBackgroundDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
              'Select Asset',
              style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            _buildAssetOption(context, 'native'),
            SizedBox(height: 2.h),
            _buildAssetOption(context, 'mcrt'),
            SizedBox(height: 3.h),
          ],
        ),
      ),
    );
  }

  Widget _buildAssetOption(BuildContext context, String asset) {
    final isSelected = selectedAsset == asset;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onAssetChanged(asset);
          Navigator.pop(context);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.accentPurple.withValues(alpha: 0.2)
                : AppTheme.primaryBackgroundDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppTheme.accentPurple : AppTheme.borderSubtle,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              _buildAssetIcon(asset),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getAssetName(asset),
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      'Balance: ${_getAssetBalance(asset)}',
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    Text(
                      '≈ \$${_getUSDBalance(asset)}',
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                CustomIconWidget(
                  iconName: 'check_circle',
                  color: AppTheme.successGreen,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _getUSDBalance(String asset) {
    final balance = double.tryParse(assetData[asset]?['balance'] ?? '0') ?? 0.0;
    final price = double.tryParse(assetData[asset]?['usdPrice'] ?? '0') ?? 0.0;
    final usdValue = balance * price;
    return usdValue.toStringAsFixed(2);
  }
}
