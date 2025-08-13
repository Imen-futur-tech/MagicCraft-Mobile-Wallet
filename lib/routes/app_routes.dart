import 'package:flutter/material.dart';
import '../presentation/send_transaction/send_transaction.dart';
import '../presentation/passcode_setup/passcode_setup.dart';
import '../presentation/dashboard/dashboard.dart';
import '../presentation/mnemonic_display/mnemonic_display.dart';
import '../presentation/wallet_setup/wallet_setup.dart';
import '../presentation/mnemonic_verification/mnemonic_verification.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/transaction_confirmation/transaction_confirmation.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splashScreen = '/splash-screen';
  static const String sendTransaction = '/send-transaction';
  static const String passcodeSetup = '/passcode-setup';
  static const String dashboard = '/dashboard';
  static const String mnemonicDisplay = '/mnemonic-display';
  static const String walletSetup = '/wallet-setup';
  static const String mnemonicVerification = '/mnemonic-verification';
  static const String transactionConfirmation = '/transaction-confirmation';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splashScreen: (context) => const SplashScreen(),
    sendTransaction: (context) => const SendTransaction(),
    passcodeSetup: (context) => const PasscodeSetup(),
    dashboard: (context) => const Dashboard(),
    mnemonicDisplay: (context) => const MnemonicDisplay(),
    walletSetup: (context) => const WalletSetup(),
    mnemonicVerification: (context) => const MnemonicVerification(),
    transactionConfirmation: (context) => const TransactionConfirmation(),
  };
}
