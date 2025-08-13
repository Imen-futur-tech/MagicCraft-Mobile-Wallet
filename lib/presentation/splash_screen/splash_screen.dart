import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_export.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';
import './widgets/magical_loading_indicator.dart';
import './widgets/mystical_particle_animation.dart';
import './widgets/typewriter_text_widget.dart';
import 'widgets/magical_loading_indicator.dart';
import 'widgets/mystical_particle_animation.dart';
import 'widgets/typewriter_text_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _particleController;
  late AnimationController _shimmerController;

  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _shimmerAnimation;

  final LocalAuthentication _localAuth = LocalAuthentication();
  bool _isInitialized = false;
  bool _hasWallet = false;
  bool _biometricAvailable = false;
  bool _showTypewriter = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startSplashSequence();
  }

  void _initializeAnimations() {
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _particleController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeIn),
    );

    _shimmerAnimation = Tween<double>(begin: -1.0, end: 1.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );
  }

  Future<void> _startSplashSequence() async {
    // Start logo animation
    _logoController.forward();

    // Start particle animation
    await Future.delayed(const Duration(milliseconds: 500));
    _particleController.forward();

    // Start shimmer effect
    await Future.delayed(const Duration(milliseconds: 800));
    _shimmerController.repeat();

    // Show typewriter text
    await Future.delayed(const Duration(milliseconds: 1200));
    setState(() => _showTypewriter = true);

    // Perform initialization checks
    await _performInitializationChecks();

    // Navigate after animation completes
    await Future.delayed(const Duration(milliseconds: 800));
    _navigateToNextScreen();
  }

  Future<void> _performInitializationChecks() async {
    try {
      // Check wallet existence
      final prefs = await SharedPreferences.getInstance();
      _hasWallet = prefs.containsKey('wallet_encrypted');

      // Check biometric availability
      _biometricAvailable = await _localAuth.canCheckBiometrics;

      setState(() => _isInitialized = true);
    } catch (e) {
      // Handle initialization errors gracefully
      setState(() => _isInitialized = true);
    }
  }

  Future<void> _navigateToNextScreen() async {
    if (!_hasWallet) {
      Navigator.pushReplacementNamed(context, AppRoutes.walletSetup);
    } else {
      // Check if biometric is enabled and available
      final prefs = await SharedPreferences.getInstance();
      final biometricEnabled = prefs.getBool('biometric_enabled') ?? false;

      if (biometricEnabled && _biometricAvailable) {
        _showBiometricPrompt();
      } else {
        // Navigate to PIN entry or dashboard
        Navigator.pushReplacementNamed(context, AppRoutes.passcodeSetup);
      }
    }
  }

  Future<void> _showBiometricPrompt() async {
    try {
      final isAuthenticated = await _localAuth.authenticate(
        localizedReason: 'Access your MagicCraft Wallet',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (isAuthenticated) {
        Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.passcodeSetup);
      }
    } catch (e) {
      Navigator.pushReplacementNamed(context, AppRoutes.passcodeSetup);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _particleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryBackgroundDark,
              AppTheme.accentPurple,
              AppTheme.primaryBackgroundDark,
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Mystical particle background
              SizedBox(
                height: 30.h,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Particle animation background
                    MysticalParticleAnimation(
                      controller: _particleController,
                    ),

                    // Main logo with shimmer
                    AnimatedBuilder(
                      animation: _logoController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _logoScale.value,
                          child: Opacity(
                            opacity: _logoOpacity.value,
                            child: Container(
                              width: 20.w,
                              height: 20.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const RadialGradient(
                                  colors: [
                                    AppTheme.goldHighlight,
                                    AppTheme.accentPurple,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        AppTheme.goldHighlight.withAlpha(153),
                                    blurRadius: 30,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Inner magical symbol
                                  const Icon(
                                    Icons.auto_fix_high,
                                    size: 60,
                                    color: AppTheme.textPrimary,
                                  ),

                                  // Shimmer overlay
                                  AnimatedBuilder(
                                    animation: _shimmerAnimation,
                                    builder: (context, child) {
                                      return Container(
                                        width: 20.w,
                                        height: 20.w,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: LinearGradient(
                                            begin: Alignment(
                                                -1.0 + _shimmerAnimation.value,
                                                0),
                                            end: Alignment(
                                                1.0 + _shimmerAnimation.value,
                                                0),
                                            colors: [
                                              Colors.transparent,
                                              AppTheme.goldHighlight
                                                  .withAlpha(77),
                                              Colors.transparent,
                                            ],
                                            stops: const [0.0, 0.5, 1.0],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 5.h),

              // MagicCraft branding
              Text(
                'MagicCraft',
                style: GoogleFonts.inter(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  letterSpacing: 2,
                ),
              )
                  .animate()
                  .slideY(
                    begin: 0.3,
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                  )
                  .fadeIn(),

              SizedBox(height: 1.h),

              // Animated tagline
              if (_showTypewriter)
                TypewriterTextWidget(
                  text: 'Your Gateway to Magical Finance',
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textSecondary,
                    letterSpacing: 0.5,
                  ),
                ),

              const Spacer(flex: 2),

              // Loading indicator
              if (_isInitialized)
                const MagicalLoadingIndicator()
              else
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  child: const CircularProgressIndicator(
                    color: AppTheme.goldHighlight,
                    strokeWidth: 3,
                  ),
                ).animate().scale(
                      duration: const Duration(milliseconds: 1000),
                      curve: Curves.easeInOut,
                    ),

              SizedBox(height: 5.h),
            ],
          ),
        ),
      ),
    );
  }
}