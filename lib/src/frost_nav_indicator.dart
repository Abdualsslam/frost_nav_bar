import 'package:flutter/material.dart';

import 'frost_nav_bar_style.dart';

/// The animated pill indicator that highlights the selected tab
/// in a [FrostNavBar].
///
/// This widget handles its own styling (background color, border, glow)
/// and responds to drag state via [isDragging].
class FrostNavIndicator extends StatelessWidget {
  /// Creates a frost navigation indicator.
  const FrostNavIndicator({
    super.key,
    required this.indicatorWidth,
    required this.isDark,
    required this.selectedColor,
    required this.indicatorColor,
    required this.isDragging,
    required this.style,
  });

  /// Width of the indicator pill.
  final double indicatorWidth;

  /// Whether the current theme is dark mode.
  final bool isDark;

  /// The accent color of the selected tab.
  final Color selectedColor;

  /// Background color of the indicator pill.
  final Color indicatorColor;

  /// Whether the indicator is currently being dragged by the user.
  final bool isDragging;

  /// Style configuration providing border radius, border width, etc.
  final FrostNavBarStyle style;

  @override
  Widget build(BuildContext context) {
    final borderColor = style.indicatorBorderColor ??
        selectedColor.withValues(
          alpha: isDragging ? (isDark ? 0.3 : 0.24) : (isDark ? 0.2 : 0.16),
        );

    return AnimatedContainer(
      duration: style.indicatorTransitionDuration,
      curve: Curves.easeOut,
      width: indicatorWidth,
      decoration: BoxDecoration(
        color: indicatorColor.withValues(
          alpha: isDragging ? (isDark ? 0.2 : 0.16) : (isDark ? 0.12 : 0.1),
        ),
        borderRadius: BorderRadius.circular(
          style.borderRadius - style.indicatorBorderRadiusOffset,
        ),
        border: Border.all(
          color: borderColor,
          width: style.indicatorBorderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: selectedColor.withValues(
              alpha: isDragging
                  ? (isDark ? 0.02 : 0.05)
                  : (isDark ? 0.07 : 0.05),
            ),
            blurRadius: isDragging ? 15 : 14,
            spreadRadius: -2,
          ),
        ],
      ),
    );
  }
}
