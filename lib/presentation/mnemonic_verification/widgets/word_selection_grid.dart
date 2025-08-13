import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class WordSelectionGrid extends StatelessWidget {
  final List<String> wordOptions;
  final String? selectedWord;
  final Function(String) onWordSelected;
  final bool isCorrect;
  final bool showFeedback;

  const WordSelectionGrid({
    super.key,
    required this.wordOptions,
    this.selectedWord,
    required this.onWordSelected,
    this.isCorrect = false,
    this.showFeedback = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 3.w,
          mainAxisSpacing: 2.h,
          childAspectRatio: 2.5,
        ),
        itemCount: wordOptions.length,
        itemBuilder: (context, index) {
          final word = wordOptions[index];
          final isSelected = selectedWord == word;

          return _buildWordButton(context, word, isSelected);
        },
      ),
    );
  }

  Widget _buildWordButton(BuildContext context, String word, bool isSelected) {
    Color borderColor = AppTheme.borderSubtle;
    Color backgroundColor = AppTheme.secondaryBackgroundDark;
    Color textColor = AppTheme.textPrimary;

    if (isSelected && showFeedback) {
      if (isCorrect) {
        borderColor = AppTheme.successGreen;
        backgroundColor = AppTheme.successGreen.withValues(alpha: 0.2);
        textColor = AppTheme.successGreen;
      } else {
        borderColor = AppTheme.errorRed;
        backgroundColor = AppTheme.errorRed.withValues(alpha: 0.2);
        textColor = AppTheme.errorRed;
      }
    } else if (isSelected) {
      borderColor = AppTheme.goldHighlight;
      backgroundColor = AppTheme.goldHighlight.withValues(alpha: 0.1);
      textColor = AppTheme.goldHighlight;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onWordSelected(word);
          },
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: borderColor,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: borderColor.withValues(alpha: 0.3),
                        blurRadius: 8,
                        spreadRadius: 0,
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    word,
                    style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                      color: textColor,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                  if (isSelected && showFeedback && isCorrect) ...[
                    SizedBox(width: 2.w),
                    CustomIconWidget(
                      iconName: 'check_circle',
                      color: AppTheme.successGreen,
                      size: 18,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
