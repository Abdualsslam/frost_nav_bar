import 'package:flutter/material.dart';

import 'frost_nav_bar_style.dart';
import 'frost_nav_item.dart';

/// A single tab item widget used inside [FrostNavBar].
///
/// Displays an icon with optional label and badge. Handles selection
/// animation, badge bounce, and accessibility semantics.
class FrostNavTabItem extends StatelessWidget {
  /// Creates a navigation tab item.
  const FrostNavTabItem({
    super.key,
    required this.item,
    required this.index,
    required this.isSelected,
    required this.selectedColor,
    required this.unselectedColor,
    required this.colorScheme,
    required this.style,
    required this.onTap,
    this.badgeBounceAnimation,
  });

  /// The navigation item data.
  final FrostNavItem item;

  /// Index of this item in the navigation bar.
  final int index;

  /// Whether this tab is currently selected.
  final bool isSelected;

  /// Color for selected state (icon, label, dot).
  final Color selectedColor;

  /// Color for unselected state.
  final Color unselectedColor;

  /// The current color scheme for badge defaults.
  final ColorScheme colorScheme;

  /// Style configuration for all visual properties.
  final FrostNavBarStyle style;

  /// Callback when this tab is tapped.
  final VoidCallback onTap;

  /// Optional bounce animation for the badge (e.g. when cart updates).
  final Animation<double>? badgeBounceAnimation;

  Widget _buildIcon() {
    final Widget rawIcon = isSelected && item.activeIcon != null
        ? item.activeIcon!
        : item.icon;

    // Wrap icon in a constrained box to enforce size
    Widget iconWidget = SizedBox(
      height: style.iconSize,
      width: style.iconSize,
      child: rawIcon,
    );

    // Add badge if count > 0
    if (item.badgeCount > 0) {
      final String badgeLabel =
          item.badgeCount > 99 ? '99+' : item.badgeCount.toString();

      iconWidget = Stack(
        clipBehavior: Clip.none,
        children: [
          iconWidget,
          Positioned(
            top: style.badgeOffsetTop,
            right: style.badgeOffsetEnd,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              constraints: BoxConstraints(
                minWidth: style.badgeSize,
                minHeight: style.badgeSize,
              ),
              decoration: BoxDecoration(
                color: style.badgeColor ??
                    (isSelected
                        ? colorScheme.secondary
                        : colorScheme.primary),
                borderRadius: BorderRadius.circular(style.badgeBorderRadius),
                border: Border.all(
                  color: style.badgeBorderColor ?? colorScheme.surface,
                  width: style.badgeBorderWidth,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                badgeLabel,
                style: TextStyle(
                  color: style.badgeTextColor,
                  fontSize: style.badgeFontSize,
                  fontWeight: style.badgeFontWeight,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      );

      // Apply bounce animation if provided
      if (badgeBounceAnimation != null) {
        iconWidget = ScaleTransition(
          scale: badgeBounceAnimation!,
          child: iconWidget,
        );
      }
    }

    return iconWidget;
  }

  @override
  Widget build(BuildContext context) {
    final iconWidget = _buildIcon();
    final dotSelectedColor = style.dotColor ?? selectedColor;
    final dotInactiveColor =
        style.dotInactiveColor ?? unselectedColor.withValues(alpha: 0.45);

    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: style.itemSpacing),
        child: Semantics(
          button: true,
          selected: isSelected,
          label: item.label,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
              focusColor: Colors.transparent,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              onTap: onTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon with selected scale
                    AnimatedScale(
                      scale: isSelected ? style.iconSelectedScale : 1.0,
                      duration: style.iconScaleDuration,
                      curve: style.iconScaleCurve,
                      child: iconWidget,
                    ),
                    const SizedBox(height: 2),
                    // Label
                    if (style.showLabels)
                      SizedBox(
                        height: style.labelHeight,
                        child: AnimatedSwitcher(
                          duration: style.labelAnimationDuration,
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          child: isSelected
                              ? Text(
                                  item.label,
                                  key: ValueKey<String>('label_$index'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: selectedColor,
                                    fontSize: style.labelFontSize,
                                    fontWeight: style.labelFontWeight,
                                    fontFamily: style.labelFontFamily,
                                    height: 1,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                    // Dot indicator
                    if (style.showDot) ...[
                      const SizedBox(height: 1),
                      AnimatedContainer(
                        duration: style.dotAnimationDuration,
                        curve: Curves.easeOut,
                        height: style.dotHeight,
                        width: isSelected
                            ? style.dotSelectedWidth
                            : style.dotUnselectedWidth,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? dotSelectedColor
                              : dotInactiveColor,
                          borderRadius:
                              BorderRadius.circular(style.dotBorderRadius),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
