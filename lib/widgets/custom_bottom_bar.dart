import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom Bottom Navigation Bar implementing Mystical Minimalism design
/// with contextual navigation for cryptocurrency wallet applications
class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final bool showLabels;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.showLabels = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF252641) : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _buildNavigationItems(context, isDark),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildNavigationItems(BuildContext context, bool isDark) {
    final items = [
      _NavigationItem(
        icon: Icons.account_balance_wallet_outlined,
        activeIcon: Icons.account_balance_wallet,
        label: 'Wallet',
        route: '/dashboard',
      ),
      _NavigationItem(
        icon: Icons.send_outlined,
        activeIcon: Icons.send,
        label: 'Send',
        route: '/send-transaction',
      ),
      _NavigationItem(
        icon: Icons.qr_code_scanner_outlined,
        activeIcon: Icons.qr_code_scanner,
        label: 'Scan',
        route: '/scan', // Future implementation
      ),
      _NavigationItem(
        icon: Icons.history_outlined,
        activeIcon: Icons.history,
        label: 'History',
        route: '/history', // Future implementation
      ),
    ];

    return items.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final isSelected = currentIndex == index;

      return Expanded(
        child: _buildNavigationButton(
          context,
          item,
          isSelected,
          index,
          isDark,
        ),
      );
    }).toList();
  }

  Widget _buildNavigationButton(
    BuildContext context,
    _NavigationItem item,
    bool isSelected,
    int index,
    bool isDark,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap(index);

          // Navigate to the corresponding route
          if (item.route != null && !isSelected) {
            Navigator.pushNamed(context, item.route!);
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon with mystical glow effect when selected
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFF1C40F).withValues(alpha: 0.2)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color:
                                const Color(0xFFF1C40F).withValues(alpha: 0.3),
                            blurRadius: 8,
                            spreadRadius: 0,
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  isSelected ? item.activeIcon : item.icon,
                  size: 24,
                  color: isSelected
                      ? const Color(0xFFF1C40F)
                      : const Color(0xFFA0A3BD),
                ),
              ),

              // Label with fade animation
              if (showLabels) ...[
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected
                        ? const Color(0xFFF1C40F)
                        : const Color(0xFFA0A3BD),
                    letterSpacing: 0.5,
                  ),
                  child: Text(item.label),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Internal class to define navigation items
class _NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String? route;

  const _NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.route,
  });
}
