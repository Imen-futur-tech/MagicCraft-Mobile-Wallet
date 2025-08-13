import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/balance_card_widget.dart';
import './widgets/network_selector_widget.dart';
import './widgets/portfolio_header_widget.dart';
import './widgets/recent_transactions_widget.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> with TickerProviderStateMixin {
  bool _isBalanceVisible = true;
  String _currentNetwork = 'Ethereum';
  bool _isRefreshing = false;
  int _currentBottomIndex = 0;
  late AnimationController _refreshAnimationController;
  late Animation<double> _refreshAnimation;

  // Mock data for networks
  final List<Map<String, dynamic>> _networks = [
    {
      'name': 'Ethereum',
      'symbol': 'ETH',
      'chainId': '1',
      'rpcUrl': 'https://mainnet.infura.io/v3/YOUR_PROJECT_ID',
    },
    {
      'name': 'Binance Smart Chain',
      'symbol': 'BNB',
      'chainId': '56',
      'rpcUrl': 'https://bsc-dataseed.binance.org/',
    },
    {
      'name': 'Polygon',
      'symbol': 'MATIC',
      'chainId': '137',
      'rpcUrl': 'https://polygon-rpc.com/',
    },
  ];

  // Mock data for balances
  final Map<String, Map<String, dynamic>> _balances = {
    'Ethereum': {
      'native': {
        'name': 'Ethereum',
        'symbol': 'ETH',
        'balance': '2.45',
        'usdValue': '\$4,890.50',
        'iconUrl': 'https://cryptologos.cc/logos/ethereum-eth-logo.png',
      },
      'mcrt': {
        'name': 'MagicCraft Token',
        'symbol': 'MCRT',
        'balance': '15,420.75',
        'usdValue': '\$1,234.56',
        'iconUrl':
            'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?w=100&h=100&fit=crop&crop=center',
      },
    },
    'Binance Smart Chain': {
      'native': {
        'name': 'BNB',
        'symbol': 'BNB',
        'balance': '8.32',
        'usdValue': '\$2,496.00',
        'iconUrl': 'https://cryptologos.cc/logos/bnb-bnb-logo.png',
      },
      'mcrt': {
        'name': 'MagicCraft Token',
        'symbol': 'MCRT',
        'balance': '8,750.25',
        'usdValue': '\$700.02',
        'iconUrl':
            'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?w=100&h=100&fit=crop&crop=center',
      },
    },
    'Polygon': {
      'native': {
        'name': 'Polygon',
        'symbol': 'MATIC',
        'balance': '1,250.80',
        'usdValue': '\$1,125.72',
        'iconUrl': 'https://cryptologos.cc/logos/polygon-matic-logo.png',
      },
      'mcrt': {
        'name': 'MagicCraft Token',
        'symbol': 'MCRT',
        'balance': '5,680.50',
        'usdValue': '\$454.44',
        'iconUrl':
            'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?w=100&h=100&fit=crop&crop=center',
      },
    },
  };

  // Mock data for recent transactions
  final List<Map<String, dynamic>> _recentTransactions = [
    {
      'type': 'send',
      'amount': '0.5 ETH',
      'timestamp': '2 hours ago',
      'status': 'completed',
      'hash': '0x1234567890abcdef1234567890abcdef12345678',
      'toAddress': '0xabcdef1234567890abcdef1234567890abcdef12',
      'network': 'ethereum',
    },
    {
      'type': 'receive',
      'amount': '1,500 MCRT',
      'timestamp': '5 hours ago',
      'status': 'completed',
      'hash': '0xfedcba0987654321fedcba0987654321fedcba09',
      'toAddress': null,
      'network': 'ethereum',
    },
    {
      'type': 'swap',
      'amount': '2.1 BNB',
      'timestamp': '1 day ago',
      'status': 'completed',
      'hash': '0x9876543210fedcba9876543210fedcba98765432',
      'toAddress': null,
      'network': 'bsc',
    },
    {
      'type': 'send',
      'amount': '500 MATIC',
      'timestamp': '2 days ago',
      'status': 'pending',
      'hash': '0x5432109876fedcba5432109876fedcba54321098',
      'toAddress': '0x1234567890abcdef1234567890abcdef12345678',
      'network': 'polygon',
    },
    {
      'type': 'receive',
      'amount': '0.25 ETH',
      'timestamp': '3 days ago',
      'status': 'failed',
      'hash': '0xabcd1234efgh5678ijkl9012mnop3456qrst7890',
      'toAddress': null,
      'network': 'ethereum',
    },
  ];

  @override
  void initState() {
    super.initState();
    _refreshAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _refreshAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _refreshAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _refreshAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: CustomAppBar(
        title: 'MagicCraft Wallet',
        showNetworkIndicator: true,
        currentNetwork: _currentNetwork,
        showBackButton: false,
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.goldHighlight,
        backgroundColor: AppTheme.secondaryBackgroundDark,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),

                // Portfolio Header
                PortfolioHeaderWidget(
                  totalValue: _calculateTotalValue(),
                  totalValueUSD: _calculateTotalValueUSD(),
                  isBalanceVisible: _isBalanceVisible,
                  onToggleVisibility: () {
                    setState(() {
                      _isBalanceVisible = !_isBalanceVisible;
                    });
                    HapticFeedback.lightImpact();
                  },
                ),

                SizedBox(height: 3.h),

                // Network Selector
                NetworkSelectorWidget(
                  currentNetwork: _currentNetwork,
                  networks: _networks,
                  onNetworkChanged: (network) {
                    setState(() {
                      _currentNetwork = network;
                    });
                    HapticFeedback.lightImpact();
                  },
                ),

                SizedBox(height: 3.h),

                // Balance Cards
                _buildBalanceSection(),

                SizedBox(height: 4.h),

                // Recent Transactions
                RecentTransactionsWidget(
                  transactions: _recentTransactions,
                  onViewAll: () {
                    // TODO: Navigate to transaction history screen
                    HapticFeedback.lightImpact();
                  },
                ),

                SizedBox(height: 10.h), // Bottom padding for navigation
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _currentBottomIndex,
        onTap: (index) {
          setState(() {
            _currentBottomIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildBalanceSection() {
    final currentBalances = _balances[_currentNetwork];
    if (currentBalances == null) return const SizedBox.shrink();

    final nativeBalance = currentBalances['native'] as Map<String, dynamic>;
    final mcrtBalance = currentBalances['mcrt'] as Map<String, dynamic>;

    return Column(
      children: [
        // Native coin balance
        BalanceCardWidget(
          coinName: nativeBalance['name'] as String,
          coinSymbol: nativeBalance['symbol'] as String,
          balance:
              _isBalanceVisible ? nativeBalance['balance'] as String : '••••••',
          usdValue: _isBalanceVisible
              ? nativeBalance['usdValue'] as String
              : '••••••',
          iconUrl: nativeBalance['iconUrl'] as String,
          isNativeCoin: true,
          onTap: () {
            HapticFeedback.lightImpact();
            // TODO: Navigate to token details
          },
        ),

        // MCRT token balance
        BalanceCardWidget(
          coinName: mcrtBalance['name'] as String,
          coinSymbol: mcrtBalance['symbol'] as String,
          balance:
              _isBalanceVisible ? mcrtBalance['balance'] as String : '••••••',
          usdValue:
              _isBalanceVisible ? mcrtBalance['usdValue'] as String : '••••••',
          iconUrl: mcrtBalance['iconUrl'] as String,
          isNativeCoin: false,
          onTap: () {
            HapticFeedback.lightImpact();
            // TODO: Navigate to token details
          },
        ),
      ],
    );
  }

  String _calculateTotalValue() {
    if (!_isBalanceVisible) return '••••••';

    double total = 0.0;
    _balances.forEach((network, balances) {
      final nativeBalance = balances['native'] as Map<String, dynamic>;
      final mcrtBalance = balances['mcrt'] as Map<String, dynamic>;

      // Parse USD values (remove $ and commas)
      final nativeUsd = (nativeBalance['usdValue'] as String)
          .replaceAll('\$', '')
          .replaceAll(',', '');
      final mcrtUsd = (mcrtBalance['usdValue'] as String)
          .replaceAll('\$', '')
          .replaceAll(',', '');

      total += double.tryParse(nativeUsd) ?? 0.0;
      total += double.tryParse(mcrtUsd) ?? 0.0;
    });

    return total.toStringAsFixed(2);
  }

  String _calculateTotalValueUSD() {
    if (!_isBalanceVisible) return '••••••';

    final totalValue = _calculateTotalValue();
    return '\$$totalValue USD';
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    _refreshAnimationController.forward();

    // Simulate network call
    await Future.delayed(const Duration(seconds: 2));

    // Add golden particle animation effect
    HapticFeedback.mediumImpact();

    _refreshAnimationController.reverse();

    setState(() {
      _isRefreshing = false;
    });
  }
}
