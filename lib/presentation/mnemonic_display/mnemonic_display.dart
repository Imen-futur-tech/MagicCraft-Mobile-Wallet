import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/copy_button.dart';
import './widgets/mnemonic_word_card.dart';
import './widgets/reveal_overlay.dart';
import './widgets/security_checklist.dart';
import './widgets/security_warning_card.dart';

class MnemonicDisplay extends StatefulWidget {
  const MnemonicDisplay({super.key});

  @override
  State<MnemonicDisplay> createState() => _MnemonicDisplayState();
}

class _MnemonicDisplayState extends State<MnemonicDisplay> {
  bool _isRevealed = false;
  bool _allChecklistItemsChecked = false;
  bool _screenshotBlocked = true;

  // Mock generated mnemonic words
  final List<String> _mnemonicWords = [
    'abandon',
    'ability',
    'able',
    'about',
    'above',
    'absent',
    'absorb',
    'abstract',
    'absurd',
    'abuse',
    'access',
    'accident'
  ];

  @override
  void initState() {
    super.initState();
    _enableScreenshotBlocking();
  }

  @override
  void dispose() {
    _disableScreenshotBlocking();
    super.dispose();
  }

  void _enableScreenshotBlocking() {
    // Enable screenshot blocking for security
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
  }

  void _disableScreenshotBlocking() {
    // Restore normal system UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  Future<void> _requestBiometricAuthentication() async {
    try {
      // Simulate biometric authentication
      await Future.delayed(const Duration(milliseconds: 500));

      HapticFeedback.mediumImpact();
      setState(() {
        _isRevealed = true;
      });

      Fluttertoast.showToast(
        msg: "Secret phrase revealed securely",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.successGreen,
        textColor: AppTheme.textPrimary,
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Authentication failed. Please try again.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.errorRed,
        textColor: AppTheme.textPrimary,
      );
    }
  }

  void _onChecklistStatusChanged(bool allChecked) {
    setState(() {
      _allChecklistItemsChecked = allChecked;
    });
  }

  void _onContinuePressed() {
    if (!_allChecklistItemsChecked) {
      Fluttertoast.showToast(
        msg: "Please complete the security checklist first",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.warningAmber,
        textColor: AppTheme.primaryBackgroundDark,
      );
      return;
    }

    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/mnemonic-verification');
  }

  void _onBackPressed() {
    HapticFeedback.lightImpact();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        title: Text(
          'Generate New Phrase?',
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
          ),
        ),
        content: Text(
          'Going back will generate a new secret phrase. Make sure you have saved the current one.',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/wallet-setup');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.goldHighlight,
              foregroundColor: AppTheme.primaryBackgroundDark,
            ),
            child: const Text('Generate New'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBackgroundDark,
        elevation: 0,
        leading: IconButton(
          onPressed: _onBackPressed,
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: AppTheme.textPrimary,
            size: 20,
          ),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'warning',
              color: AppTheme.warningAmber,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Your Secret Phrase',
              style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Security Warning Card
                    const SecurityWarningCard(),

                    SizedBox(height: 3.h),

                    // Mnemonic Words Grid
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Stack(
                        children: [
                          // Grid of mnemonic words
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 2.w,
                              mainAxisSpacing: 2.h,
                              childAspectRatio: 1.2,
                            ),
                            itemCount: _mnemonicWords.length,
                            itemBuilder: (context, index) {
                              return MnemonicWordCard(
                                index: index,
                                word: _mnemonicWords[index],
                                isRevealed: _isRevealed,
                              );
                            },
                          ),

                          // Reveal overlay
                          if (!_isRevealed)
                            Positioned.fill(
                              child: RevealOverlay(
                                onReveal: _requestBiometricAuthentication,
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 4.h),

                    // Security Checklist
                    SecurityChecklist(
                      onAllItemsChecked: _onChecklistStatusChanged,
                    ),

                    SizedBox(height: 3.h),

                    // Copy Button
                    if (_isRevealed)
                      CopyButton(
                        mnemonicWords: _mnemonicWords,
                        isEnabled: _isRevealed,
                      ),

                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ),

            // Bottom Action Button
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.secondaryBackgroundDark,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      _allChecklistItemsChecked ? _onContinuePressed : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _allChecklistItemsChecked
                        ? AppTheme.goldHighlight
                        : AppTheme.borderSubtle,
                    foregroundColor: _allChecklistItemsChecked
                        ? AppTheme.primaryBackgroundDark
                        : AppTheme.textSecondary,
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: _allChecklistItemsChecked ? 2 : 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "I've Written It Down",
                        style:
                            AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                          color: _allChecklistItemsChecked
                              ? AppTheme.primaryBackgroundDark
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 2.w),
                      CustomIconWidget(
                        iconName: 'arrow_forward',
                        color: _allChecklistItemsChecked
                            ? AppTheme.primaryBackgroundDark
                            : AppTheme.textSecondary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
