import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class AdvancedOptions extends StatefulWidget {
  final bool isExpanded;
  final VoidCallback onToggle;
  final double gasPrice;
  final Function(double) onGasPriceChanged;
  final Map<String, double> gasPricePresets;
  final String selectedPreset;
  final Function(String) onPresetChanged;
  final bool isCustomGas;
  final Function(bool) onCustomGasToggle;

  const AdvancedOptions({
    super.key,
    required this.isExpanded,
    required this.onToggle,
    required this.gasPrice,
    required this.onGasPriceChanged,
    required this.gasPricePresets,
    required this.selectedPreset,
    required this.onPresetChanged,
    required this.isCustomGas,
    required this.onCustomGasToggle,
  });

  @override
  State<AdvancedOptions> createState() => _AdvancedOptionsState();
}

class _AdvancedOptionsState extends State<AdvancedOptions>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  final TextEditingController _customGasController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    if (widget.isExpanded) {
      _animationController.forward();
    }

    _customGasController.text = widget.gasPrice.toStringAsFixed(1);
  }

  @override
  void didUpdateWidget(AdvancedOptions oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }

    if (widget.gasPrice != oldWidget.gasPrice && !widget.isCustomGas) {
      _customGasController.text = widget.gasPrice.toStringAsFixed(1);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _customGasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.secondaryBackgroundDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                widget.onToggle();
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'tune',
                      color: AppTheme.accentPurple,
                      size: 24,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Text(
                        'Advanced Options',
                        style:
                            AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: widget.isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: CustomIconWidget(
                        iconName: 'keyboard_arrow_down',
                        color: AppTheme.textSecondary,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: Container(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 1,
                    color: AppTheme.borderSubtle,
                    margin: EdgeInsets.only(bottom: 3.h),
                  ),
                  _buildGasPriceSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGasPriceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Gas Price',
              style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${widget.gasPrice.toStringAsFixed(1)} Gwei',
              style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                color: AppTheme.goldHighlight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),
        _buildGasPresets(),
        SizedBox(height: 2.h),
        _buildCustomGasToggle(),
        if (widget.isCustomGas) ...[
          SizedBox(height: 2.h),
          _buildCustomGasInput(),
        ] else ...[
          SizedBox(height: 2.h),
          _buildGasSlider(),
        ],
      ],
    );
  }

  Widget _buildGasPresets() {
    return Row(
      children: widget.gasPricePresets.entries.map((entry) {
        final isSelected =
            widget.selectedPreset == entry.key && !widget.isCustomGas;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
                right: entry.key != widget.gasPricePresets.keys.last ? 2.w : 0),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.lightImpact();
                  widget.onCustomGasToggle(false);
                  widget.onPresetChanged(entry.key);
                  widget.onGasPriceChanged(entry.value);
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.accentPurple.withValues(alpha: 0.2)
                        : AppTheme.primaryBackgroundDark,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.accentPurple
                          : AppTheme.borderSubtle,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        entry.key,
                        style:
                            AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                          color: isSelected
                              ? AppTheme.accentPurple
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        '${entry.value.toStringAsFixed(1)}',
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCustomGasToggle() {
    return Row(
      children: [
        Switch(
          value: widget.isCustomGas,
          onChanged: (value) {
            HapticFeedback.lightImpact();
            widget.onCustomGasToggle(value);
          },
          activeColor: AppTheme.goldHighlight,
          activeTrackColor: AppTheme.goldHighlight.withValues(alpha: 0.3),
          inactiveThumbColor: AppTheme.textSecondary,
          inactiveTrackColor: AppTheme.borderSubtle,
        ),
        SizedBox(width: 2.w),
        Text(
          'Custom Gas Price',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomGasInput() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primaryBackgroundDark,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: TextFormField(
        controller: _customGasController,
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
        ],
        onChanged: (value) {
          final gasPrice = double.tryParse(value) ?? 0.0;
          widget.onGasPriceChanged(gasPrice);
        },
        style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
          color: AppTheme.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: 'Enter gas price',
          hintStyle: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary.withValues(alpha: 0.7),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(3.w),
          suffixText: 'Gwei',
          suffixStyle: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildGasSlider() {
    final minGas =
        widget.gasPricePresets.values.reduce((a, b) => a < b ? a : b);
    final maxGas =
        widget.gasPricePresets.values.reduce((a, b) => a > b ? a : b);

    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppTheme.goldHighlight,
        inactiveTrackColor: AppTheme.borderSubtle,
        thumbColor: AppTheme.goldHighlight,
        overlayColor: AppTheme.goldHighlight.withValues(alpha: 0.2),
        valueIndicatorColor: AppTheme.goldHighlight,
        valueIndicatorTextStyle:
            AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
          color: AppTheme.primaryBackgroundDark,
          fontWeight: FontWeight.w600,
        ),
      ),
      child: Slider(
        value: widget.gasPrice.clamp(minGas, maxGas),
        min: minGas,
        max: maxGas,
        divisions: 20,
        label: '${widget.gasPrice.toStringAsFixed(1)} Gwei',
        onChanged: (value) {
          widget.onGasPriceChanged(value);
        },
      ),
    );
  }
}
