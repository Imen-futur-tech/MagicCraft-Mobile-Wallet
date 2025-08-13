import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/action_card_widget.dart';
import './widgets/trust_signals_widget.dart';
import './widgets/wizard_illustration_widget.dart';

class WalletSetup extends StatefulWidget {
  const WalletSetup({super.key});

  @override
  State<WalletSetup> createState() => _WalletSetupState();
}

class _WalletSetupState extends State<WalletSetup>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _fadeAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: _buildContent(context),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Stack(
      children: [
        // Background gradient
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppTheme.primaryBackgroundDark,
                AppTheme.accentPurple.withValues(alpha: 0.1),
                AppTheme.primaryBackgroundDark,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        ),

        // Main content
        SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 4.h),

              // Header with mystical border
              _buildHeader(),

              SizedBox(height: 6.h),

              // Wizard illustration
              const WizardIllustrationWidget(),

              SizedBox(height: 4.h),

              // Welcome message
              _buildWelcomeMessage(),

              SizedBox(height: 6.h),

              // Action cards
              _buildActionCards(),

              SizedBox(height: 4.h),

              // Trust signals
              const TrustSignalsWidget(),

              SizedBox(height: 4.h),
            ],
          ),
        ),

        // Loading overlay
        if (_isLoading) _buildLoadingOverlay(),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppTheme.goldHighlight.withValues(alpha: 0.3),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            AppTheme.goldHighlight.withValues(alpha: 0.1),
            Colors.transparent,
          ],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'auto_awesome',
            color: AppTheme.goldHighlight,
            size: 5.w,
          ),
          SizedBox(width: 2.w),
          Text(
            'Create New Wallet',
            style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(width: 2.w),
          CustomIconWidget(
            iconName: 'auto_awesome',
            color: AppTheme.goldHighlight,
            size: 5.w,
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeMessage() {
    return Column(
      children: [
        Text(
          'Welcome to MagicCraft Wallet',
          style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 2.h),
        Text(
          'Your gateway to the magical world of decentralized finance. Choose how you\'d like to begin your journey.',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildActionCards() {
    return Column(
      children: [
        ActionCardWidget(
          title: 'Create New Wallet',
          description:
              'Generate a fresh 12-word recovery phrase with military-grade encryption. Your keys will be stored securely on your device.',
          iconName: 'auto_fix_high',
          isCreateWallet: true,
          onTap: _handleCreateWallet,
        ),
        ActionCardWidget(
          title: 'Import Existing Wallet',
          description:
              'Restore your wallet using your 12-word recovery phrase. Your existing assets and transaction history will be available.',
          iconName: 'description',
          onTap: _handleImportWallet,
        ),
      ],
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      color: AppTheme.overlayDark,
      child: Center(
        child: Container(
          padding: EdgeInsets.all(6.w),
          decoration: BoxDecoration(
            color: AppTheme.darkTheme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppTheme.goldHighlight.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 12.w,
                height: 12.w,
                child: CircularProgressIndicator(
                  valueColor:
                      AlwaysStoppedAnimation<Color>(AppTheme.goldHighlight),
                  strokeWidth: 3,
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                'Generating secure entropy...',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                'Please wait while we create your wallet',
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleCreateWallet() async {
    HapticFeedback.mediumImpact();

    // Show security warning first
    final shouldProceed = await _showSecurityWarning();
    if (!shouldProceed) return;

    setState(() => _isLoading = true);

    // Simulate entropy collection and mnemonic generation
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    if (mounted) {
      Navigator.pushNamed(context, '/mnemonic-display');
    }
  }

  void _handleImportWallet() {
    HapticFeedback.lightImpact();

    // Navigate to import screen (future implementation)
    _showComingSoonDialog('Import Wallet');
  }

  Future<bool> _showSecurityWarning() async {
    return await showModalBottomSheet<bool>(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => Container(
            decoration: const BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: EdgeInsets.all(5.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10.w,
                  height: 1.h,
                  decoration: BoxDecoration(
                    color: AppTheme.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(height: 3.h),
                CustomIconWidget(
                  iconName: 'warning_amber',
                  color: AppTheme.warningAmber,
                  size: 12.w,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Important Security Notice',
                  style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Your recovery phrase is the master key to your wallet. Write it down and store it safely offline. Never share it with anyone or store it digitally.',
                  style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppTheme.textSecondary),
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                        ),
                        child: Text(
                          'Cancel',
                          style: AppTheme.darkTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.goldHighlight,
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                        ),
                        child: Text(
                          'I Understand',
                          style: AppTheme.darkTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: AppTheme.primaryBackgroundDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ) ??
        false;
  }

  void _showComingSoonDialog(String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'construction',
              color: AppTheme.goldHighlight,
              size: 6.w,
            ),
            SizedBox(width: 2.w),
            Text(
              'Coming Soon',
              style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
        content: Text(
          '$feature functionality will be available in the next update. Stay tuned for magical updates!',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Got it',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.goldHighlight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
