import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class AmountInput extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final VoidCallback onMaxPressed;
  final String selectedAsset;
  final Map<String, dynamic> assetData;
  final String? errorText;
  final bool isConverting;

  const AmountInput({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onMaxPressed,
    required this.selectedAsset,
    required this.assetData,
    this.errorText,
    this.isConverting = false,
  });

  @override
  State<AmountInput> createState() => _AmountInputState();
}

class _AmountInputState extends State<AmountInput> {
  bool _isFocused = false;
  bool _showUSD = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Amount',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      _showUSD = !_showUSD;
                    });
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: AppTheme.accentPurple.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.accentPurple.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _showUSD ? 'USD' : _getAssetSymbol(),
                          style:
                              AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.accentPurple,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 1.w),
                        CustomIconWidget(
                          iconName: 'swap_horiz',
                          color: AppTheme.accentPurple,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.errorText != null
                    ? AppTheme.errorRed
                    : _isFocused
                        ? AppTheme.goldHighlight
                        : AppTheme.borderSubtle,
                width: _isFocused ? 2 : 1,
              ),
              boxShadow: _isFocused
                  ? [
                      BoxShadow(
                        color: AppTheme.goldHighlight.withValues(alpha: 0.2),
                        blurRadius: 8,
                        spreadRadius: 0,
                      ),
                    ]
                  : null,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Focus(
                    onFocusChange: (hasFocus) {
                      setState(() {
                        _isFocused = hasFocus;
                      });
                    },
                    child: TextFormField(
                      controller: widget.controller,
                      onChanged: widget.onChanged,
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d*')),
                      ],
                      style:
                          AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: InputDecoration(
                        hintText: _showUSD ? '0.00' : '0.0',
                        hintStyle: AppTheme.darkTheme.textTheme.headlineSmall
                            ?.copyWith(
                          color: AppTheme.textSecondary.withValues(alpha: 0.5),
                          fontWeight: FontWeight.w600,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 2.h,
                        ),
                        prefixText: _showUSD ? '\$ ' : '',
                        prefixStyle: AppTheme.darkTheme.textTheme.headlineSmall
                            ?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        suffixIcon: widget.isConverting
                            ? Container(
                                width: 6.w,
                                height: 6.w,
                                margin: EdgeInsets.all(2.w),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppTheme.goldHighlight,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  height: 6.h,
                  color: AppTheme.borderSubtle,
                ),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      widget.onMaxPressed();
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                      child: Text(
                        'MAX',
                        style:
                            AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.goldHighlight,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 1.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (widget.errorText != null)
                Expanded(
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'error_outline',
                        color: AppTheme.errorRed,
                        size: 16,
                      ),
                      SizedBox(width: 1.w),
                      Expanded(
                        child: Text(
                          widget.errorText!,
                          style:
                              AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.errorRed,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Expanded(
                  child: Text(
                    _getConversionText(),
                    style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              Text(
                'Balance: ${_getAvailableBalance()}',
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getAssetSymbol() {
    switch (widget.selectedAsset) {
      case 'native':
        return 'ETH'; // This would be dynamic based on network
      case 'mcrt':
        return 'MCRT';
      default:
        return 'TOKEN';
    }
  }

  String _getConversionText() {
    final amount = widget.controller.text;
    if (amount.isEmpty || double.tryParse(amount) == null) {
      return '';
    }

    final value = double.parse(amount);
    final price = double.tryParse(
            widget.assetData[widget.selectedAsset]?['usdPrice'] ?? '0') ??
        0.0;

    if (_showUSD) {
      final tokenAmount = price > 0 ? value / price : 0.0;
      return '≈ ${tokenAmount.toStringAsFixed(6)} ${_getAssetSymbol()}';
    } else {
      final usdValue = value * price;
      return '≈ \$${usdValue.toStringAsFixed(2)}';
    }
  }

  String _getAvailableBalance() {
    final balance = widget.assetData[widget.selectedAsset]?['balance'] ?? '0.0';
    return '$balance ${_getAssetSymbol()}';
  }
}
