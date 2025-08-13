import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/magical_continue_button.dart';
import './widgets/verification_challenge_card.dart';
import './widgets/verification_progress_bar.dart';
import './widgets/word_selection_grid.dart';

class MnemonicVerification extends StatefulWidget {
  const MnemonicVerification({super.key});

  @override
  State<MnemonicVerification> createState() => _MnemonicVerificationState();
}

class _MnemonicVerificationState extends State<MnemonicVerification>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;

  // Mock mnemonic phrase for verification
  final List<String> _correctMnemonic = [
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

  // BIP39 decoy words for increased difficulty
  final List<String> _decoyWords = [
    'account',
    'achieve',
    'acquire',
    'across',
    'action',
    'actor',
    'actual',
    'adapt',
    'address',
    'adjust',
    'admit',
    'adult',
    'advance',
    'advice',
    'aerobic',
    'affair',
    'afford',
    'afraid'
  ];

  // Verification state
  int _currentVerificationStep = 0;
  final List<int> _verificationPositions = [
    3,
    7,
    11
  ]; // Random positions (1-indexed)
  final Map<int, String> _userSelections = {};
  final Map<int, bool> _verificationResults = {};
  int _attemptCount = 0;
  final int _maxAttempts = 3;
  bool _showFeedback = false;
  bool _isVerificationComplete = false;
  String? _selectedWord;
  bool _showShakeAnimation = false;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );
    _backgroundAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_backgroundController);

    _backgroundController.repeat();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  List<String> _generateWordOptions(int position) {
    final correctWord = _correctMnemonic[position - 1];
    final options = <String>[correctWord];

    // Add 5 random decoy words
    final availableDecoys = List<String>.from(_decoyWords);
    availableDecoys.shuffle();

    for (int i = 0; i < 5 && i < availableDecoys.length; i++) {
      if (!options.contains(availableDecoys[i])) {
        options.add(availableDecoys[i]);
      }
    }

    // Shuffle the options
    options.shuffle();
    return options;
  }

  void _onWordSelected(String word) {
    setState(() {
      _selectedWord = word;
      _showFeedback = false;
    });
  }

  void _verifySelection() {
    if (_selectedWord == null) return;

    final currentPosition = _verificationPositions[_currentVerificationStep];
    final correctWord = _correctMnemonic[currentPosition - 1];
    final isCorrect = _selectedWord == correctWord;

    setState(() {
      _userSelections[currentPosition] = _selectedWord!;
      _verificationResults[currentPosition] = isCorrect;
      _showFeedback = true;
    });

    if (isCorrect) {
      HapticFeedback.heavyImpact();
      _showSuccessMessage();

      Future.delayed(const Duration(milliseconds: 1500), () {
        if (_currentVerificationStep < _verificationPositions.length - 1) {
          _moveToNextStep();
        } else {
          _completeVerification();
        }
      });
    } else {
      HapticFeedback.heavyImpact();
      setState(() {
        _showShakeAnimation = true;
      });

      _attemptCount++;
      _showErrorMessage();

      Future.delayed(const Duration(milliseconds: 600), () {
        setState(() {
          _showShakeAnimation = false;
        });
      });

      if (_attemptCount >= _maxAttempts) {
        _showMaxAttemptsDialog();
      } else {
        Future.delayed(const Duration(milliseconds: 2000), () {
          setState(() {
            _selectedWord = null;
            _showFeedback = false;
          });
        });
      }
    }
  }

  void _moveToNextStep() {
    setState(() {
      _currentVerificationStep++;
      _selectedWord = null;
      _showFeedback = false;
      _attemptCount = 0;
    });
  }

  void _completeVerification() {
    setState(() {
      _isVerificationComplete = true;
    });

    _showCompletionDialog();
  }

  void _showSuccessMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: AppTheme.successGreen,
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              'Correct! Well done, wizard.',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.successGreen.withValues(alpha: 0.2),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  void _showErrorMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'error',
              color: AppTheme.errorRed,
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              'Incorrect word. Try again! (${_maxAttempts - _attemptCount} attempts left)',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.errorRed.withValues(alpha: 0.2),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 2000),
      ),
    );
  }

  void _showMaxAttemptsDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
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
              'Maximum Attempts Reached',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        content: Text(
          'You\'ve reached the maximum number of attempts. Please review your seed phrase again to ensure you have it correctly recorded.',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, '/mnemonic-display');
            },
            child: Text(
              'Review Phrase',
              style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                color: AppTheme.goldHighlight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'auto_awesome',
              color: AppTheme.goldHighlight,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Verification Complete!',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.goldHighlight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomImageWidget(
              imageUrl:
                  "https://images.pexels.com/photos/1103970/pexels-photo-1103970.jpeg?auto=compress&cs=tinysrgb&w=400",
              width: 20.w,
              height: 20.w,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 2.h),
            Text(
              'Excellent work, wizard! You have successfully verified your magical seed phrase. Your spellbook is now ready for enchantment.',
              textAlign: TextAlign.center,
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamed(context, '/passcode-setup');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.goldHighlight,
                foregroundColor: AppTheme.primaryBackgroundDark,
                padding: EdgeInsets.symmetric(vertical: 2.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Continue to Passcode Setup',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.primaryBackgroundDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentPosition = _verificationPositions[_currentVerificationStep];
    final wordOptions = _generateWordOptions(currentPosition);
    final isCorrect = _verificationResults[currentPosition] ?? false;

    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topRight,
                radius: 1.5,
                colors: [
                  AppTheme.accentPurple.withValues(
                    alpha: 0.1 + 0.05 * _backgroundAnimation.value,
                  ),
                  AppTheme.primaryBackgroundDark,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Custom App Bar
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    child: Row(
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              Navigator.pop(context);
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: EdgeInsets.all(2.w),
                              child: CustomIconWidget(
                                iconName: 'arrow_back_ios',
                                color: AppTheme.textPrimary,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Verify Your Phrase',
                            textAlign: TextAlign.center,
                            style: AppTheme.darkTheme.textTheme.titleLarge
                                ?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w), // Balance the back button
                      ],
                    ),
                  ),

                  // Progress Bar
                  VerificationProgressBar(
                    currentStep: 2,
                    totalSteps: 3,
                    isAnimating: _isVerificationComplete,
                  ),

                  SizedBox(height: 4.h),

                  // Main Content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Challenge Card
                          VerificationChallengeCard(
                            wordPosition: currentPosition,
                            selectedWord: _selectedWord,
                            showShakeAnimation: _showShakeAnimation,
                          ),

                          SizedBox(height: 4.h),

                          // Word Selection Grid
                          WordSelectionGrid(
                            wordOptions: wordOptions,
                            selectedWord: _selectedWord,
                            onWordSelected: _onWordSelected,
                            isCorrect: isCorrect,
                            showFeedback: _showFeedback,
                          ),

                          SizedBox(height: 4.h),

                          // Need to see phrase again link
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                HapticFeedback.lightImpact();
                                Navigator.pushNamed(
                                    context, '/mnemonic-display');
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  vertical: 1.5.h,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomIconWidget(
                                      iconName: 'visibility',
                                      color: AppTheme.accentPurple,
                                      size: 18,
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      'Need to see phrase again?',
                                      style: AppTheme
                                          .darkTheme.textTheme.bodyMedium
                                          ?.copyWith(
                                        color: AppTheme.accentPurple,
                                        fontWeight: FontWeight.w500,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppTheme.accentPurple,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 4.h),
                        ],
                      ),
                    ),
                  ),

                  // Continue Button
                  Container(
                    padding: EdgeInsets.only(bottom: 4.h),
                    child: MagicalContinueButton(
                      isEnabled: _selectedWord != null && !_showFeedback,
                      onPressed: _verifySelection,
                      text: _currentVerificationStep ==
                              _verificationPositions.length - 1
                          ? 'Complete Verification'
                          : 'Verify Selection',
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
