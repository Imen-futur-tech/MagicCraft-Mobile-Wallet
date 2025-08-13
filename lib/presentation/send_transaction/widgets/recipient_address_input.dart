import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class RecipientAddressInput extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final VoidCallback onQRScan;
  final VoidCallback onPaste;
  final String? errorText;
  final bool isValidating;

  const RecipientAddressInput({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onQRScan,
    required this.onPaste,
    this.errorText,
    this.isValidating = false,
  });

  @override
  State<RecipientAddressInput> createState() => _RecipientAddressInputState();
}

class _RecipientAddressInputState extends State<RecipientAddressInput> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recipient Address',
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
                      style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textPrimary,
                        fontFamily: 'JetBrainsMono',
                      ),
                      decoration: InputDecoration(
                        hintText: '0x1234...abcd',
                        hintStyle:
                            AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondary.withValues(alpha: 0.7),
                          fontFamily: 'JetBrainsMono',
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 2.h,
                        ),
                        suffixIcon: widget.isValidating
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
                      maxLines: 2,
                      minLines: 1,
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  height: 6.h,
                  color: AppTheme.borderSubtle,
                ),
                _buildActionButton(
                  icon: 'qr_code_scanner',
                  tooltip: 'Scan QR Code',
                  onTap: widget.onQRScan,
                ),
                Container(
                  width: 1,
                  height: 6.h,
                  color: AppTheme.borderSubtle,
                ),
                _buildActionButton(
                  icon: 'content_paste',
                  tooltip: 'Paste',
                  onTap: widget.onPaste,
                ),
              ],
            ),
          ),
          if (widget.errorText != null) ...[
            SizedBox(height: 0.5.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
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
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.errorRed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 12.w,
          height: 6.h,
          child: Center(
            child: CustomIconWidget(
              iconName: icon,
              color: AppTheme.textSecondary,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
