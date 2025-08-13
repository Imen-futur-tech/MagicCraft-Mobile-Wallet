import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/biometric_toggle_card.dart';
import './widgets/pin_indicator.dart';
import './widgets/pin_input_grid.dart';
import './widgets/security_message_card.dart';
import './widgets/setup_header.dart';

class PasscodeSetup extends StatefulWidget {
  const PasscodeSetup({super.key});

  @override
  State<PasscodeSetup> createState() => _PasscodeSetupState();
}

class _PasscodeSetupState extends State<PasscodeSetup>
    with TickerProviderStateMixin {
  String _currentPin = '';
  String _confirmPin = '';
  bool _isConfirmingPin = false;
  bool _isBiometricEnabled = false;
  bool _isBiometricAvailable = false;
  bool _isLoading = false;
  String _errorMessage = '';

  late AnimationController _loadingController;
  late Animation<double> _loadingAnimation;

  // Mock data for demonstration
  final List<Map<String, dynamic>> _securityTips = [
    {
      "title": "Remember Your PIN",
      "message":
          "Your PIN is the key to your magical vault. Write it down and store it safely - we cannot recover it for you.",
      "icon": "warning"
    },
    {
      "title": "Strong PIN Required",
      "message":
          "Use at least 6 digits and avoid simple patterns like 123456 or repeated numbers for maximum security.",
      "icon": "security"
    },
  ];

  @override
  void initState() {
    super.initState();
    _checkBiometricAvailability();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _loadingController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _loadingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _loadingController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  Future<void> _checkBiometricAvailability() async {
    try {
      // Mock biometric availability check
      setState(() {
        _isBiometricAvailable = Platform.isIOS || Platform.isAndroid;
      });
    } catch (e) {
      setState(() {
        _isBiometricAvailable = false;
      });
    }
  }

  void _onKeyPressed(String key) {
    if (_isLoading) return;

    setState(() {
      _errorMessage = '';

      if (_isConfirmingPin) {
        if (_confirmPin.length < 6) {
          _confirmPin += key;
        }
      } else {
        if (_currentPin.length < 6) {
          _currentPin += key;
        }
      }
    });

    _validatePin();
  }

  void _onDeletePressed() {
    if (_isLoading) return;

    setState(() {
      _errorMessage = '';

      if (_isConfirmingPin) {
        if (_confirmPin.isNotEmpty) {
          _confirmPin = _confirmPin.substring(0, _confirmPin.length - 1);
        }
      } else {
        if (_currentPin.isNotEmpty) {
          _currentPin = _currentPin.substring(0, _currentPin.length - 1);
        }
      }
    });
  }

  void _validatePin() {
    if (!_isConfirmingPin && _currentPin.length == 6) {
      // Validate PIN strength
      if (_isWeakPin(_currentPin)) {
        setState(() {
          _errorMessage =
              'Please choose a stronger PIN. Avoid simple patterns.';
        });
        return;
      }

      // Move to confirmation step
      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {
          _isConfirmingPin = true;
          _errorMessage = '';
        });
      });
    } else if (_isConfirmingPin && _confirmPin.length == 6) {
      // Check if PINs match
      if (_currentPin == _confirmPin) {
        _setupWallet();
      } else {
        setState(() {
          _errorMessage = 'PINs do not match. Please try again.';
          _confirmPin = '';
        });

        // Reset to first PIN entry after delay
        Future.delayed(const Duration(milliseconds: 1500), () {
          setState(() {
            _isConfirmingPin = false;
            _currentPin = '';
            _errorMessage = '';
          });
        });
      }
    }
  }

  bool _isWeakPin(String pin) {
    // Check for simple patterns
    if (pin == '123456' ||
        pin == '654321' ||
        pin == '111111' ||
        pin == '000000' ||
        pin == '123123' ||
        pin == '456789') {
      return true;
    }

    // Check for repeated digits
    if (RegExp(r'^(\d)\1{5}$').hasMatch(pin)) {
      return true;
    }

    return false;
  }

  Future<void> _setupWallet() async {
    setState(() {
      _isLoading = true;
    });

    _loadingController.forward();

    try {
      // Mock wallet setup process
      await Future.delayed(const Duration(milliseconds: 2000));

      // Mock secure storage of PIN and biometric setup
      await _storePinSecurely(_currentPin);

      if (_isBiometricEnabled && _isBiometricAvailable) {
        await _setupBiometricAuthentication();
      }

      // Navigate to dashboard
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/dashboard',
          (route) => false,
        );
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Setup failed. Please try again.';
        _isLoading = false;
        _isConfirmingPin = false;
        _currentPin = '';
        _confirmPin = '';
      });
      _loadingController.reset();
    }
  }

  Future<void> _storePinSecurely(String pin) async {
    // Mock secure storage implementation
    // In real implementation, this would use flutter_secure_storage
    // with iOS Keychain and Android Keystore encryption
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> _setupBiometricAuthentication() async {
    // Mock biometric setup implementation
    // In real implementation, this would use local_auth package
    await Future.delayed(const Duration(milliseconds: 300));
  }

  void _onBiometricToggle(bool enabled) {
    HapticFeedback.lightImpact();
    setState(() {
      _isBiometricEnabled = enabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: AppTheme.textPrimary,
            size: 20,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Secure Your Wallet',
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading ? _buildLoadingView() : _buildSetupView(),
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _loadingAnimation,
            builder: (context, child) {
              return Container(
                width: 20.w,
                height: 20.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      AppTheme.goldHighlight,
                      AppTheme.accentPurple,
                      AppTheme.goldHighlight,
                    ],
                    stops: [0.0, 0.5, 1.0],
                    transform:
                        GradientRotation(_loadingAnimation.value * 2 * 3.14159),
                  ),
                ),
                child: Container(
                  margin: EdgeInsets.all(0.5.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primaryBackgroundDark,
                  ),
                  child: Center(
                    child: CustomIconWidget(
                      iconName: 'auto_awesome',
                      color: AppTheme.goldHighlight,
                      size: 32,
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 4.h),
          Text(
            'Securing Your Wallet...',
            style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Encrypting your PIN and initializing security',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSetupView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 2.h),
          SetupHeader(
            title: _isConfirmingPin ? 'Confirm Your PIN' : 'Create Your PIN',
            subtitle: _isConfirmingPin
                ? 'Enter your PIN again to confirm'
                : 'Choose a secure 6-digit PIN to protect your wallet',
          ),
          SizedBox(height: 4.h),
          PinIndicator(
            pinLength:
                _isConfirmingPin ? _confirmPin.length : _currentPin.length,
            maxLength: 6,
          ),
          SizedBox(height: 2.h),
          if (_errorMessage.isNotEmpty) ...[
            Container(
              margin: EdgeInsets.symmetric(horizontal: 6.w),
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.errorRed.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.errorRed.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'error_outline',
                    color: AppTheme.errorRed,
                    size: 20,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      _errorMessage,
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.errorRed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.h),
          ],
          SizedBox(height: 4.h),
          PinInputGrid(
            onKeyPressed: _onKeyPressed,
            onDeletePressed: _onDeletePressed,
            isEnabled: !_isLoading,
          ),
          SizedBox(height: 4.h),
          if (!_isConfirmingPin) ...[
            BiometricToggleCard(
              isEnabled: _isBiometricEnabled,
              onToggle: _onBiometricToggle,
              isAvailable: _isBiometricAvailable,
            ),
            SizedBox(height: 3.h),
            ..._securityTips
                .map((tip) => Padding(
                      padding: EdgeInsets.only(bottom: 2.h),
                      child: SecurityMessageCard(
                        title: tip["title"] as String,
                        message: tip["message"] as String,
                        iconName: tip["icon"] as String,
                      ),
                    ))
                .toList(),
          ],
          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}
