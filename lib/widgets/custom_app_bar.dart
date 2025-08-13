import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom AppBar widget implementing Mystical Minimalism design
/// for cryptocurrency wallet applications with contextual actions
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final bool showNetworkIndicator;
  final String? currentNetwork;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.showBackButton = true,
    this.onBackPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.showNetworkIndicator = false,
    this.currentNetwork,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AppBar(
      title: _buildTitle(context, isDark),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
      foregroundColor: foregroundColor ?? theme.appBarTheme.foregroundColor,
      elevation: elevation,
      systemOverlayStyle:
          isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      leading: _buildLeading(context),
      actions: _buildActions(context),
      flexibleSpace:
          showNetworkIndicator ? _buildNetworkIndicator(context) : null,
    );
  }

  Widget _buildTitle(BuildContext context, bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF1A1B2F),
            letterSpacing: 0.15,
          ),
        ),
        if (showNetworkIndicator && currentNetwork != null)
          Container(
            margin: const EdgeInsets.only(top: 2),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF6E4B9E).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF6E4B9E).withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Text(
              currentNetwork!,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6E4B9E),
                letterSpacing: 0.5,
              ),
            ),
          ),
      ],
    );
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;

    if (showBackButton && Navigator.of(context).canPop()) {
      return IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
        onPressed: () {
          HapticFeedback.lightImpact();
          if (onBackPressed != null) {
            onBackPressed!();
          } else {
            Navigator.of(context).pop();
          }
        },
        tooltip: 'Back',
      );
    }

    return null;
  }

  List<Widget>? _buildActions(BuildContext context) {
    final List<Widget> actionWidgets = [];

    // Add network switching action for main screens
    if (_shouldShowNetworkAction()) {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Icons.swap_horiz, size: 24),
          onPressed: () {
            HapticFeedback.lightImpact();
            _showNetworkSwitcher(context);
          },
          tooltip: 'Switch Network',
        ),
      );
    }

    // Add settings action for dashboard
    if (title == 'Dashboard') {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Icons.settings_outlined, size: 24),
          onPressed: () {
            HapticFeedback.lightImpact();
            // Navigate to settings when implemented
          },
          tooltip: 'Settings',
        ),
      );
    }

    // Add scan QR action for send transaction
    if (title == 'Send Transaction') {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Icons.qr_code_scanner, size: 24),
          onPressed: () {
            HapticFeedback.lightImpact();
            // Implement QR scanner
          },
          tooltip: 'Scan QR Code',
        ),
      );
    }

    // Add custom actions
    if (actions != null) {
      actionWidgets.addAll(actions!);
    }

    return actionWidgets.isNotEmpty ? actionWidgets : null;
  }

  Widget? _buildNetworkIndicator(BuildContext context) {
    if (!showNetworkIndicator || currentNetwork == null) return null;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF6E4B9E).withValues(alpha: 0.1),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  bool _shouldShowNetworkAction() {
    return title == 'Dashboard' ||
        title == 'Send Transaction' ||
        showNetworkIndicator;
  }

  void _showNetworkSwitcher(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF252641),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF3A3B52),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Select Network',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            _buildNetworkOption(context, 'Ethereum', 'ETH', true),
            _buildNetworkOption(context, 'Polygon', 'MATIC', false),
            _buildNetworkOption(context, 'Binance Smart Chain', 'BNB', false),
            _buildNetworkOption(context, 'Avalanche', 'AVAX', false),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkOption(
      BuildContext context, String name, String symbol, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            Navigator.pop(context);
            // Implement network switching logic
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF6E4B9E).withValues(alpha: 0.2)
                  : const Color(0xFF1A1B2F),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF6E4B9E)
                    : const Color(0xFF3A3B52),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1C40F).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      symbol[0],
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFF1C40F),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        symbol,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFA0A3BD),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF2ECC71),
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
