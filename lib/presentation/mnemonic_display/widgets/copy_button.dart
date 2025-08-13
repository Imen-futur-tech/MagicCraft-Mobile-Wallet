import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class CopyButton extends StatefulWidget {
  final List<String> mnemonicWords;
  final bool isEnabled;

  const CopyButton({
    super.key,
    required this.mnemonicWords,
    required this.isEnabled,
  });

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton> {
  bool _isCopied = false;
  int _countdown = 0;
  Timer? _countdownTimer;

  void _copyToClipboard() async {
    if (!widget.isEnabled) return;

    final mnemonicString = widget.mnemonicWords.join(' ');
    await Clipboard.setData(ClipboardData(text: mnemonicString));

    HapticFeedback.mediumImpact();

    setState(() {
      _isCopied = true;
      _countdown = 10;
    });

    // Start countdown timer
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _countdown--;
      });

      if (_countdown <= 0) {
        timer.cancel();
        _clearClipboard();
      }
    });
  }

  void _clearClipboard() async {
    await Clipboard.setData(const ClipboardData(text: ''));
    setState(() {
      _isCopied = false;
      _countdown = 0;
    });
    _countdownTimer?.cancel();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: OutlinedButton(
        onPressed: widget.isEnabled ? _copyToClipboard : null,
        style: OutlinedButton.styleFrom(
          foregroundColor:
              _isCopied ? AppTheme.successGreen : AppTheme.goldHighlight,
          side: BorderSide(
            color: widget.isEnabled
                ? (_isCopied ? AppTheme.successGreen : AppTheme.goldHighlight)
                : AppTheme.borderSubtle,
            width: 1.5,
          ),
          padding: EdgeInsets.symmetric(vertical: 2.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: _isCopied ? 'check_circle' : 'content_copy',
              color: widget.isEnabled
                  ? (_isCopied ? AppTheme.successGreen : AppTheme.goldHighlight)
                  : AppTheme.textSecondary,
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              _isCopied
                  ? 'Copied! Auto-clear in ${_countdown}s'
                  : 'Copy to Clipboard',
              style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                color: widget.isEnabled
                    ? (_isCopied
                        ? AppTheme.successGreen
                        : AppTheme.goldHighlight)
                    : AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
