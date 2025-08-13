import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/advanced_options.dart';
import './widgets/amount_input.dart';
import './widgets/asset_selector.dart';
import './widgets/qr_scanner_modal.dart';
import './widgets/recipient_address_input.dart';
import './widgets/transaction_preview.dart';

class SendTransaction extends StatefulWidget {
  const SendTransaction({super.key});

  @override
  State<SendTransaction> createState() => _SendTransactionState();
}

class _SendTransactionState extends State<SendTransaction> {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Form state
  String _selectedAsset = 'native';
  String _currentNetwork = 'Ethereum';
  bool _isAdvancedExpanded = false;
  bool _isValidatingAddress = false;
  bool _isConvertingAmount = false;
  bool _isEstimatingGas = false;
  String? _addressError;
  String? _amountError;

  // Gas settings
  double _gasPrice = 20.0;
  double _estimatedGas = 21000.0;
  String _selectedGasPreset = 'Standard';
  bool _isCustomGas = false;
  final Map<String, double> _gasPricePresets = {
    'Slow': 15.0,
    'Standard': 20.0,
    'Fast': 30.0,
  };

  // Mock asset data
  final Map<String, dynamic> _assetData = {
    'native': {
      'balance': '2.45678',
      'usdPrice': '2340.50',
    },
    'mcrt': {
      'balance': '1250.0',
      'usdPrice': '0.085',
    },
  };

  @override
  void initState() {
    super.initState();
    _addressController.addListener(_onAddressChanged);
    _amountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    _addressController.dispose();
    _amountController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onAddressChanged() {
    final address = _addressController.text.trim();
    if (address.isEmpty) {
      setState(() {
        _addressError = null;
        _isValidatingAddress = false;
      });
      return;
    }

    setState(() {
      _isValidatingAddress = true;
      _addressError = null;
    });

    // Simulate address validation
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isValidatingAddress = false;
          _addressError = _validateAddress(address);
        });
      }
    });
  }

  void _onAmountChanged() {
    final amount = _amountController.text.trim();
    if (amount.isEmpty) {
      setState(() {
        _amountError = null;
        _isConvertingAmount = false;
      });
      return;
    }

    setState(() {
      _isConvertingAmount = true;
      _amountError = null;
    });

    // Simulate amount validation and conversion
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isConvertingAmount = false;
          _amountError = _validateAmount(amount);
        });
        _estimateGas();
      }
    });
  }

  String? _validateAddress(String address) {
    if (address.length < 10) {
      return 'Address is too short';
    }

    final regex = RegExp(r'^0x[a-fA-F0-9]{40}$');
    if (!regex.hasMatch(address)) {
      return 'Invalid address format';
    }

    // Check if it's a contract address (mock validation)
    if (address.toLowerCase().contains('dead') ||
        address.toLowerCase().contains('0000')) {
      return 'Cannot send to burn address';
    }

    return null;
  }

  String? _validateAmount(String amount) {
    final value = double.tryParse(amount);
    if (value == null || value <= 0) {
      return 'Please enter a valid amount';
    }

    final balance =
        double.tryParse(_assetData[_selectedAsset]?['balance'] ?? '0') ?? 0.0;
    if (value > balance) {
      return 'Insufficient balance';
    }

    // Check minimum transfer amount
    if (value < 0.000001) {
      return 'Amount too small';
    }

    return null;
  }

  void _estimateGas() {
    if (_amountController.text.isEmpty || _addressController.text.isEmpty) {
      return;
    }

    setState(() {
      _isEstimatingGas = true;
    });

    // Simulate gas estimation
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _isEstimatingGas = false;
          _estimatedGas = _selectedAsset == 'native' ? 21000.0 : 65000.0;
        });
      }
    });
  }

  void _onQRScan() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => QRScannerModal(
        onAddressScanned: (address) {
          _addressController.text = address;
          HapticFeedback.lightImpact();
        },
      ),
    );
  }

  void _onPaste() async {
    HapticFeedback.lightImpact();
    final clipboardData = await Clipboard.getData('text/plain');
    if (clipboardData?.text != null) {
      _addressController.text = clipboardData!.text!;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Address pasted from clipboard'),
            backgroundColor: AppTheme.successGreen,
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _onMaxPressed() {
    HapticFeedback.lightImpact();
    final balance = _assetData[_selectedAsset]?['balance'] ?? '0.0';

    if (_selectedAsset == 'native') {
      // Reserve some balance for gas fees
      final balanceValue = double.tryParse(balance) ?? 0.0;
      final gasReserve = (_gasPrice * _estimatedGas) / 1000000000;
      final maxAmount = (balanceValue - gasReserve).clamp(0.0, balanceValue);
      _amountController.text = maxAmount.toStringAsFixed(6);
    } else {
      _amountController.text = balance;
    }
  }

  void _onAssetChanged(String asset) {
    setState(() {
      _selectedAsset = asset;
      _amountController.clear();
      _amountError = null;
    });
    _estimateGas();
  }

  void _onGasPriceChanged(double gasPrice) {
    setState(() {
      _gasPrice = gasPrice;
    });
  }

  void _onPresetChanged(String preset) {
    setState(() {
      _selectedGasPreset = preset;
    });
  }

  void _onCustomGasToggle(bool isCustom) {
    setState(() {
      _isCustomGas = isCustom;
    });
  }

  bool _isFormValid() {
    return _addressController.text.isNotEmpty &&
        _amountController.text.isNotEmpty &&
        _addressError == null &&
        _amountError == null &&
        !_isValidatingAddress &&
        !_isConvertingAmount &&
        !_isEstimatingGas;
  }

  void _onContinue() {
    if (!_isFormValid()) return;

    HapticFeedback.mediumImpact();

    // Show confirmation dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildConfirmationDialog(),
    );
  }

  Widget _buildConfirmationDialog() {
    return Dialog(
      backgroundColor: AppTheme.secondaryBackgroundDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.goldHighlight.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomIconWidget(
                iconName: 'security',
                color: AppTheme.goldHighlight,
                size: 32,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'Confirm Transaction',
              style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Please review your transaction details carefully. This action cannot be undone.',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppTheme.textSecondary),
                      foregroundColor: AppTheme.textSecondary,
                    ),
                    child: Text('Cancel'),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      Navigator.of(context).pop();
                      _processTransaction();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.goldHighlight,
                      foregroundColor: AppTheme.primaryBackgroundDark,
                    ),
                    child: Text('Confirm'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _processTransaction() {
    // Show processing dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: AppTheme.secondaryBackgroundDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                valueColor:
                    AlwaysStoppedAnimation<Color>(AppTheme.goldHighlight),
              ),
              SizedBox(height: 3.h),
              Text(
                'Processing Transaction',
                style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                'Please wait while your transaction is being processed...',
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );

    // Simulate transaction processing
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pop(); // Close processing dialog

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'check_circle',
                  color: Colors.white,
                  size: 20,
                ),
                SizedBox(width: 2.w),
                Text('Transaction submitted successfully!'),
              ],
            ),
            backgroundColor: AppTheme.successGreen,
            duration: Duration(seconds: 3),
          ),
        );

        // Navigate back to dashboard
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/dashboard',
          (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: AppBar(
        title: Text('Send Transaction'),
        backgroundColor: AppTheme.primaryBackgroundDark,
        foregroundColor: AppTheme.textPrimary,
        elevation: 0,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios_new',
            color: AppTheme.textPrimary,
            size: 20,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            Navigator.of(context).pop();
          },
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 4.w),
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: AppTheme.accentPurple.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.accentPurple.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Text(
              _currentNetwork,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.accentPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.only(bottom: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),

                  // Recipient Address Input
                  RecipientAddressInput(
                    controller: _addressController,
                    onChanged: (value) {}, // Handled by listener
                    onQRScan: _onQRScan,
                    onPaste: _onPaste,
                    errorText: _addressError,
                    isValidating: _isValidatingAddress,
                  ),

                  SizedBox(height: 2.h),

                  // Asset Selector
                  AssetSelector(
                    selectedAsset: _selectedAsset,
                    assetData: _assetData,
                    onAssetChanged: _onAssetChanged,
                    currentNetwork: _currentNetwork,
                  ),

                  SizedBox(height: 2.h),

                  // Amount Input
                  AmountInput(
                    controller: _amountController,
                    onChanged: (value) {}, // Handled by listener
                    onMaxPressed: _onMaxPressed,
                    selectedAsset: _selectedAsset,
                    assetData: _assetData,
                    errorText: _amountError,
                    isConverting: _isConvertingAmount,
                  ),

                  SizedBox(height: 2.h),

                  // Advanced Options
                  AdvancedOptions(
                    isExpanded: _isAdvancedExpanded,
                    onToggle: () {
                      setState(() {
                        _isAdvancedExpanded = !_isAdvancedExpanded;
                      });
                    },
                    gasPrice: _gasPrice,
                    onGasPriceChanged: _onGasPriceChanged,
                    gasPricePresets: _gasPricePresets,
                    selectedPreset: _selectedGasPreset,
                    onPresetChanged: _onPresetChanged,
                    isCustomGas: _isCustomGas,
                    onCustomGasToggle: _onCustomGasToggle,
                  ),

                  SizedBox(height: 3.h),

                  // Transaction Preview
                  if (_addressController.text.isNotEmpty &&
                      _amountController.text.isNotEmpty &&
                      _addressError == null &&
                      _amountError == null)
                    TransactionPreview(
                      recipientAddress: _addressController.text,
                      amount: _amountController.text,
                      selectedAsset: _selectedAsset,
                      gasPrice: _gasPrice,
                      estimatedGas: _estimatedGas,
                      assetData: _assetData,
                      currentNetwork: _currentNetwork,
                    ),

                  SizedBox(height: 12.h), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(5.w),
        decoration: BoxDecoration(
          color: AppTheme.secondaryBackgroundDark,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: _isFormValid() ? _onContinue : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isFormValid()
                    ? AppTheme.goldHighlight
                    : AppTheme.textSecondary.withValues(alpha: 0.3),
                foregroundColor: _isFormValid()
                    ? AppTheme.primaryBackgroundDark
                    : AppTheme.textSecondary,
                elevation: _isFormValid() ? 4 : 0,
                shadowColor: _isFormValid()
                    ? AppTheme.goldHighlight.withValues(alpha: 0.3)
                    : Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isEstimatingGas
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 5.w,
                          height: 5.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.primaryBackgroundDark,
                            ),
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          'Estimating Gas...',
                          style: AppTheme.darkTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: AppTheme.primaryBackgroundDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      'Continue',
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: _isFormValid()
                            ? AppTheme.primaryBackgroundDark
                            : AppTheme.textSecondary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}