import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:local_auth/local_auth.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_export.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_app_bar.dart';
import './widgets/confirmation_actions.dart';
import './widgets/security_warnings_card.dart';
import './widgets/transaction_status_overlay.dart';
import './widgets/transaction_summary_card.dart';
import 'widgets/confirmation_actions.dart';
import 'widgets/security_warnings_card.dart';
import 'widgets/transaction_status_overlay.dart';
import 'widgets/transaction_summary_card.dart';

class TransactionConfirmation extends StatefulWidget {
  const TransactionConfirmation({super.key});

  @override
  State<TransactionConfirmation> createState() =>
      _TransactionConfirmationState();
}

class _TransactionConfirmationState extends State<TransactionConfirmation>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  final LocalAuthentication _localAuth = LocalAuthentication();

  // Transaction data (would come from previous screen)
  Map<String, dynamic> _transactionData = {
    'recipientAddress': '0x742d35Cc6634C0532925a3b8D456Bf8d729',
    'recipientShortAddress': '0x742d...729',
    'network': 'Ethereum',
    'networkIcon': 'https://cryptologos.cc/logos/ethereum-eth-logo.png',
    'sendAmount': '2.5',
    'sendSymbol': 'ETH',
    'sendUsdValue': '\$4,987.50',
    'gasEstimate': '0.0045',
    'gasSymbol': 'ETH',
    'gasUsdValue': '\$8.97',
    'totalAmount': '2.5045',
    'totalSymbol': 'ETH',
    'totalUsdValue': '\$4,996.47',
    'transactionHash': '0x9a1b2c3d4e5f6789012345678901234567890123456789',
  };

  bool _isLoading = false;
  bool _showStatusOverlay = false;
  String _transactionStatus = 'pending'; // pending, success, failed

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadTransactionData();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));

    _slideController.forward();
  }

  void _loadTransactionData() {
    // Get transaction data from route arguments
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      setState(() {
        _transactionData = args;
      });
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: const CustomAppBar(
        title: 'Confirm Transaction',
        showBackButton: true,
        showNetworkIndicator: false,
      ),
      body: Stack(
        children: [
          SlideTransition(
            position: _slideAnimation,
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Transaction Summary
                    TransactionSummaryCard(
                      transactionData: _transactionData,
                    )
                        .animate()
                        .slideX(
                          begin: -0.3,
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOut,
                        )
                        .fadeIn(),

                    SizedBox(height: 3.h),

                    // Security Warnings
                    SecurityWarningsCard()
                        .animate()
                        .slideX(
                          begin: 0.3,
                          duration: const Duration(milliseconds: 600),
                          delay: const Duration(milliseconds: 200),
                          curve: Curves.easeOut,
                        )
                        .fadeIn(),

                    SizedBox(height: 15.h), // Space for bottom actions
                  ],
                ),
              ),
            ),
          ),

          // Bottom Actions
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ConfirmationActions(
              isLoading: _isLoading,
              onConfirm: _handleConfirm,
              onCancel: _handleCancel,
            ).animate().slideY(
                  begin: 1,
                  duration: const Duration(milliseconds: 600),
                  delay: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                ),
          ),

          // Transaction Status Overlay
          if (_showStatusOverlay)
            TransactionStatusOverlay(
              status: _transactionStatus,
              transactionHash: _transactionData['transactionHash'],
              onClose: _handleStatusOverlayClose,
              onViewInWallet: _handleViewInWallet,
            ),
        ],
      ),
    );
  }

  Future<void> _handleConfirm() async {
    setState(() => _isLoading = true);
    HapticFeedback.lightImpact();

    try {
      // Try biometric authentication first
      final biometricResult = await _attemptBiometricAuth();

      if (biometricResult) {
        await _processTransaction();
      } else {
        // Fallback to PIN entry (would navigate to PIN screen)
        await _showPinEntry();
      }
    } catch (e) {
      _showErrorDialog(e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<bool> _attemptBiometricAuth() async {
    try {
      final isAvailable = await _localAuth.canCheckBiometrics;
      if (!isAvailable) return false;

      return await _localAuth.authenticate(
        localizedReason: 'Confirm transaction with biometric authentication',
        options: const AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }

  Future<void> _showPinEntry() async {
    // Mock PIN entry dialog
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        title: Text(
          'Enter PIN',
          style: GoogleFonts.inter(color: AppTheme.textPrimary),
        ),
        content: Text(
          'Please enter your wallet PIN to confirm this transaction.',
          style: GoogleFonts.inter(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Confirm'),
          ),
        ],
      ),
    );

    if (result == true) {
      await _processTransaction();
    }
  }

  Future<void> _processTransaction() async {
    setState(() {
      _showStatusOverlay = true;
      _transactionStatus = 'pending';
    });

    // Simulate transaction processing
    await Future.delayed(const Duration(seconds: 3));

    // Mock success/failure (80% success rate)
    final success = DateTime.now().millisecond % 5 != 0;

    setState(() {
      _transactionStatus = success ? 'success' : 'failed';
    });

    HapticFeedback.heavyImpact();
  }

  void _handleCancel() {
    HapticFeedback.lightImpact();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        title: Text(
          'Cancel Transaction',
          style: GoogleFonts.inter(color: AppTheme.textPrimary),
        ),
        content: Text(
          'Are you sure you want to cancel this transaction?',
          style: GoogleFonts.inter(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Continue'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorRed,
            ),
            child: Text('Cancel Transaction'),
          ),
        ],
      ),
    );
  }

  void _handleStatusOverlayClose() {
    setState(() => _showStatusOverlay = false);

    if (_transactionStatus == 'success') {
      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
    }
  }

  void _handleViewInWallet() {
    Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
  }

  void _showErrorDialog(String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        title: Text(
          'Transaction Error',
          style: GoogleFonts.inter(color: AppTheme.errorRed),
        ),
        content: Text(
          'Failed to process transaction: $error',
          style: GoogleFonts.inter(color: AppTheme.textSecondary),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}