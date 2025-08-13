import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BalanceCardWidget extends StatelessWidget {
  final String coinName;
  final String coinSymbol;
  final String balance;
  final String usdValue;
  final String iconUrl;
  final bool isNativeCoin;
  final VoidCallback? onTap;

  const BalanceCardWidget({
    super.key,
    required this.coinName,
    required this.coinSymbol,
    required this.balance,
    required this.usdValue,
    required this.iconUrl,
    this.isNativeCoin = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (onTap != null) {
              HapticFeedback.lightImpact();
              onTap!();
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              gradient: isNativeCoin
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.accentPurple.withValues(alpha: 0.3),
                        AppTheme.goldHighlight.withValues(alpha: 0.2),
                      ],
                    )
                  : null,
              color: isNativeCoin ? null : AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isNativeCoin
                    ? AppTheme.goldHighlight.withValues(alpha: 0.3)
                    : AppTheme.borderSubtle,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: isNativeCoin
                      ? AppTheme.goldHighlight.withValues(alpha: 0.1)
                      : AppTheme.shadowDark,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBackgroundDark,
                    borderRadius: BorderRadius.circular(8.w),
                    border: Border.all(
                      color: isNativeCoin
                          ? AppTheme.goldHighlight.withValues(alpha: 0.5)
                          : AppTheme.borderSubtle,
                      width: 2,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6.w),
                    child: CustomImageWidget(
                      imageUrl: iconUrl,
                      width: 10.w,
                      height: 10.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coinName,
                        style:
                            AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        coinSymbol,
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      balance,
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: isNativeCoin
                            ? AppTheme.goldHighlight
                            : AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      usdValue,
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
