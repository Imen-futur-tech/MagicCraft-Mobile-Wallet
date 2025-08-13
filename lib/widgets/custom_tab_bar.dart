import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom TabBar widget implementing Mystical Minimalism design
/// for cryptocurrency wallet applications with gesture-based navigation
class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final int currentIndex;
  final Function(int) onTap;
  final bool isScrollable;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final TabBarVariant variant;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
    this.isScrollable = false,
    this.padding,
    this.backgroundColor,
    this.variant = TabBarVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ??
            (isDark ? const Color(0xFF252641) : Colors.white),
        boxShadow: variant == TabBarVariant.elevated
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: _buildTabContent(context, isDark),
    );
  }

  Widget _buildTabContent(BuildContext context, bool isDark) {
    switch (variant) {
      case TabBarVariant.segmented:
        return _buildSegmentedTabs(context, isDark);
      case TabBarVariant.pills:
        return _buildPillTabs(context, isDark);
      case TabBarVariant.primary:
      default:
        return _buildPrimaryTabs(context, isDark);
    }
  }

  Widget _buildPrimaryTabs(BuildContext context, bool isDark) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = currentIndex == index;

          return _buildPrimaryTab(context, tab, isSelected, index, isDark);
        }).toList(),
      ),
    );
  }

  Widget _buildPrimaryTab(
    BuildContext context,
    String tab,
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
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color:
                    isSelected ? const Color(0xFFF1C40F) : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            tab,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected
                  ? const Color(0xFFF1C40F)
                  : const Color(0xFFA0A3BD),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSegmentedTabs(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1B2F) : const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = currentIndex == index;

          return Expanded(
            child: _buildSegmentedTab(context, tab, isSelected, index, isDark),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSegmentedTab(
    BuildContext context,
    String tab,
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
        },
        borderRadius: BorderRadius.circular(6),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? const Color(0xFF252641) : Colors.white)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              tab,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected
                    ? (isDark ? Colors.white : const Color(0xFF1A1B2F))
                    : const Color(0xFFA0A3BD),
                letterSpacing: 0.1,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPillTabs(BuildContext context, bool isDark) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = currentIndex == index;

          return _buildPillTab(context, tab, isSelected, index, isDark);
        }).toList(),
      ),
    );
  }

  Widget _buildPillTab(
    BuildContext context,
    String tab,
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
        },
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF6E4B9E).withValues(alpha: 0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF6E4B9E)
                  : const Color(0xFF3A3B52),
              width: 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: const Color(0xFF6E4B9E).withValues(alpha: 0.3),
                      blurRadius: 8,
                      spreadRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Text(
            tab,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected
                  ? const Color(0xFF6E4B9E)
                  : const Color(0xFFA0A3BD),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),
    );
  }
}

/// Enum defining different tab bar variants
enum TabBarVariant {
  primary, // Underline indicator
  segmented, // Segmented control style
  pills, // Pill-shaped tabs
  elevated, // Elevated with shadow
}
