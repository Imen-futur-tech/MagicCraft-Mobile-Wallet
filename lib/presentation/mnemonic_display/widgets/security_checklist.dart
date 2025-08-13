import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class SecurityChecklist extends StatefulWidget {
  final Function(bool) onAllItemsChecked;

  const SecurityChecklist({
    super.key,
    required this.onAllItemsChecked,
  });

  @override
  State<SecurityChecklist> createState() => _SecurityChecklistState();
}

class _SecurityChecklistState extends State<SecurityChecklist> {
  bool _writtenDown = false;
  bool _storedSecurely = false;
  bool _neverShareDigitally = false;

  void _updateChecklistStatus() {
    final allChecked = _writtenDown && _storedSecurely && _neverShareDigitally;
    widget.onAllItemsChecked(allChecked);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.secondaryBackgroundDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
        boxShadow: AppTheme.elevatedShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'checklist',
                color: AppTheme.goldHighlight,
                size: 20,
              ),
              SizedBox(width: 3.w),
              Text(
                'Security Checklist',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          _buildChecklistItem(
            'I have written down my secret phrase offline',
            _writtenDown,
            (value) {
              setState(() {
                _writtenDown = value ?? false;
                _updateChecklistStatus();
              });
            },
            'edit_note',
          ),
          SizedBox(height: 2.h),
          _buildChecklistItem(
            'I will store it in a secure location',
            _storedSecurely,
            (value) {
              setState(() {
                _storedSecurely = value ?? false;
                _updateChecklistStatus();
              });
            },
            'lock',
          ),
          SizedBox(height: 2.h),
          _buildChecklistItem(
            'I will never share it digitally or with anyone',
            _neverShareDigitally,
            (value) {
              setState(() {
                _neverShareDigitally = value ?? false;
                _updateChecklistStatus();
              });
            },
            'security',
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistItem(
    String text,
    bool isChecked,
    Function(bool?) onChanged,
    String iconName,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Transform.scale(
          scale: 1.2,
          child: Checkbox(
            value: isChecked,
            onChanged: onChanged,
            activeColor: AppTheme.goldHighlight,
            checkColor: AppTheme.primaryBackgroundDark,
            side: BorderSide(
              color: AppTheme.borderSubtle,
              width: 2,
            ),
          ),
        ),
        SizedBox(width: 3.w),
        CustomIconWidget(
          iconName: iconName,
          color: isChecked ? AppTheme.successGreen : AppTheme.textSecondary,
          size: 18,
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: Text(
            text,
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: isChecked ? AppTheme.textPrimary : AppTheme.textSecondary,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
