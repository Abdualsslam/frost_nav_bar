import 'package:flutter/material.dart';

/// Visual style configuration for [FrostNavBar].
///
/// All color properties are optional. When `null`, sensible defaults are
/// derived from the current [Theme].
///
/// ```dart
/// FrostNavBarStyle(
///   height: 60,
///   blurSigma: 20,
///   borderRadius: 30,
///   selectedColor: Colors.blue,
///   indicatorWidthOffset: 12,
///   indicatorDragScale: 1.2,
///   badgeSize: 18,
/// )
/// ```
class FrostNavBarStyle {
  /// Creates a style configuration for the navigation bar.
  const FrostNavBarStyle({
    // --- Colors ---
    this.selectedColor,
    this.unselectedColor,
    this.barGradientColors,
    this.borderColor,
    this.badgeColor,
    this.badgeBorderColor,
    this.badgeTextColor = Colors.white,
    this.indicatorColor,
    this.indicatorBorderColor,
    this.dotColor,
    this.dotInactiveColor,
    this.shadowColor,
    this.glowColor,
    // --- Bar dimensions ---
    this.blurSigma = 16.0,
    this.height = 56.0,
    this.borderRadius = 28.0,
    this.borderWidth = 0.8,
    this.horizontalPadding = 12.0,
    this.bottomPadding = 4.0,
    this.innerHorizontalPadding,
    this.innerVerticalPadding = 4.0,
    // --- Icon ---
    this.iconSize = 22.0,
    this.iconSelectedScale = 1.08,
    this.iconScaleDuration = const Duration(milliseconds: 280),
    this.iconScaleCurve = Curves.easeOutBack,
    // --- Label ---
    this.labelFontSize = 10.0,
    this.labelFontWeight = FontWeight.w600,
    this.labelFontFamily,
    this.labelHeight = 12.0,
    this.labelAnimationDuration = const Duration(milliseconds: 220),
    this.showLabels = true,
    // --- Dot indicator (below label) ---
    this.dotHeight = 2.5,
    this.dotSelectedWidth = 18.0,
    this.dotUnselectedWidth = 4.0,
    this.dotBorderRadius = 2.0,
    this.dotAnimationDuration = const Duration(milliseconds: 260),
    this.showDot = true,
    // --- Indicator pill ---
    this.indicatorWidthOffset = 8.0,
    this.indicatorOverflow = 2.0,
    this.indicatorBorderWidth = 0.8,
    this.indicatorBorderRadiusOffset = 4.0,
    this.indicatorDragScale = 1.13,
    this.indicatorIdleScale = 1.05,
    this.indicatorScaleDuration = const Duration(milliseconds: 140),
    this.indicatorScaleCurve = Curves.easeOutBack,
    this.indicatorAnimationDuration = const Duration(milliseconds: 520),
    this.indicatorAnimationCurve = Curves.easeOutBack,
    this.indicatorTransitionDuration = const Duration(milliseconds: 140),
    this.showIndicator = true,
    // --- Badge ---
    this.badgeSize = 16.0,
    this.badgeFontSize = 9.0,
    this.badgeFontWeight = FontWeight.w700,
    this.badgeBorderWidth = 1.0,
    this.badgeBorderRadius = 10.0,
    this.badgeOffsetTop = -7.0,
    this.badgeOffsetEnd = -10.0,
    this.badgeBouncePeakScale = 1.3,
    this.badgeBounceDuration = const Duration(milliseconds: 300),
    // --- Shadow ---
    this.shadowBlurRadius = 24.0,
    this.shadowOffset = const Offset(0, 10),
    this.shadowSpreadRadius = -8.0,
    this.glowBlurRadius = 20.0,
    this.glowSpreadRadius = -6.0,
    // --- Behavior ---
    this.enableHapticFeedback = true,
    this.enableDragging = true,
    this.itemSpacing = 4.0,
  });

  // ─── Colors ────────────────────────────────────────────────────────

  /// Color for the selected tab icon, label, and indicator border.
  /// Defaults to `Colors.white` in dark mode, `colorScheme.primary` in light.
  final Color? selectedColor;

  /// Color for unselected tab icons.
  /// Defaults to a muted gray.
  final Color? unselectedColor;

  /// Gradient colors for the bar background `[topColor, bottomColor]`.
  /// Defaults to frosted glass appropriate for the current brightness.
  final List<Color>? barGradientColors;

  /// Border color of the bar.
  /// Defaults to semi-transparent white.
  final Color? borderColor;

  /// Badge background color.
  /// Defaults to `colorScheme.secondary` when selected, `colorScheme.primary` otherwise.
  final Color? badgeColor;

  /// Badge border color.
  /// Defaults to `colorScheme.surface`.
  final Color? badgeBorderColor;

  /// Badge text color.
  final Color badgeTextColor;

  /// Indicator background color.
  /// Defaults to a translucent version of [selectedColor].
  final Color? indicatorColor;

  /// Indicator border color.
  /// Defaults to a translucent version of [selectedColor].
  final Color? indicatorBorderColor;

  /// Dot indicator color when selected.
  /// Defaults to [selectedColor].
  final Color? dotColor;

  /// Dot indicator color when unselected.
  /// Defaults to a translucent [unselectedColor].
  final Color? dotInactiveColor;

  /// Shadow color of the bar.
  /// Defaults to black (dark) or grey (light) with alpha.
  final Color? shadowColor;

  /// Glow color below the bar.
  /// Defaults to a translucent [selectedColor].
  final Color? glowColor;

  // ─── Bar Dimensions ────────────────────────────────────────────────

  /// Blur strength for the frosted glass backdrop.
  final double blurSigma;

  /// Height of the navigation bar.
  final double height;

  /// Border radius of the bar.
  final double borderRadius;

  /// Border width of the bar.
  final double borderWidth;

  /// Horizontal padding around the outside of the bar.
  final double horizontalPadding;

  /// Bottom padding (safe area minimum).
  final double bottomPadding;

  /// Inner horizontal padding of the bar container.
  /// Defaults to `horizontalPadding * 0.5` if null.
  final double? innerHorizontalPadding;

  /// Inner vertical padding of the bar container.
  final double innerVerticalPadding;

  // ─── Icon ──────────────────────────────────────────────────────────

  /// Size of tab icons.
  final double iconSize;

  /// Scale factor when the icon is selected (e.g. 1.08 = 8% bigger).
  final double iconSelectedScale;

  /// Duration of the icon scale animation.
  final Duration iconScaleDuration;

  /// Curve of the icon scale animation.
  final Curve iconScaleCurve;

  // ─── Label ─────────────────────────────────────────────────────────

  /// Font size of the selected label.
  final double labelFontSize;

  /// Font weight of the selected label.
  final FontWeight labelFontWeight;

  /// Font family of the selected label. Defaults to the theme font.
  final String? labelFontFamily;

  /// Reserved height for the label area.
  final double labelHeight;

  /// Duration of the label appear/disappear animation.
  final Duration labelAnimationDuration;

  /// Whether to show tab labels at all.
  final bool showLabels;

  // ─── Dot Indicator ─────────────────────────────────────────────────

  /// Height of the small dot indicator below the label.
  final double dotHeight;

  /// Width of the dot when the tab is selected.
  final double dotSelectedWidth;

  /// Width of the dot when the tab is unselected.
  final double dotUnselectedWidth;

  /// Border radius of the dot indicator.
  final double dotBorderRadius;

  /// Duration of the dot width animation.
  final Duration dotAnimationDuration;

  /// Whether to show the dot indicator.
  final bool showDot;

  // ─── Indicator Pill ────────────────────────────────────────────────

  /// Amount subtracted from item width to compute indicator width.
  /// Higher values = smaller indicator. Default: 8.
  final double indicatorWidthOffset;

  /// How many pixels the indicator overflows above/below the bar.
  final double indicatorOverflow;

  /// Border width of the indicator pill.
  final double indicatorBorderWidth;

  /// Offset subtracted from bar's [borderRadius] for the indicator radius.
  final double indicatorBorderRadiusOffset;

  /// Scale of the indicator when being dragged.
  final double indicatorDragScale;

  /// Scale of the indicator when idle (not dragging).
  final double indicatorIdleScale;

  /// Duration of the indicator scale animation (drag start/end).
  final Duration indicatorScaleDuration;

  /// Curve of the indicator scale animation.
  final Curve indicatorScaleCurve;

  /// Duration of the indicator slide animation when switching tabs.
  final Duration indicatorAnimationDuration;

  /// Curve of the indicator slide animation.
  final Curve indicatorAnimationCurve;

  /// Duration of the indicator color/size transition.
  final Duration indicatorTransitionDuration;

  /// Whether to show the sliding indicator pill.
  final bool showIndicator;

  // ─── Badge ─────────────────────────────────────────────────────────

  /// Minimum size of the badge circle.
  final double badgeSize;

  /// Font size of the badge text.
  final double badgeFontSize;

  /// Font weight of the badge text.
  final FontWeight badgeFontWeight;

  /// Border width of the badge.
  final double badgeBorderWidth;

  /// Border radius of the badge.
  final double badgeBorderRadius;

  /// Vertical offset of the badge from the top of the icon.
  final double badgeOffsetTop;

  /// Horizontal offset of the badge from the end of the icon.
  final double badgeOffsetEnd;

  /// Peak scale of the badge bounce animation (1.0 = no bounce).
  final double badgeBouncePeakScale;

  /// Duration of the badge bounce animation.
  final Duration badgeBounceDuration;

  // ─── Shadow ────────────────────────────────────────────────────────

  /// Primary shadow blur radius.
  final double shadowBlurRadius;

  /// Primary shadow offset.
  final Offset shadowOffset;

  /// Primary shadow spread radius.
  final double shadowSpreadRadius;

  /// Glow blur radius (secondary shadow).
  final double glowBlurRadius;

  /// Glow spread radius (secondary shadow).
  final double glowSpreadRadius;

  // ─── Behavior ──────────────────────────────────────────────────────

  /// Whether to trigger haptic feedback on tab change.
  final bool enableHapticFeedback;

  /// Whether the indicator can be dragged between tabs.
  final bool enableDragging;

  /// Horizontal spacing between each tab item.
  final double itemSpacing;

  // ─── copyWith ──────────────────────────────────────────────────────

  /// Creates a copy of this style with the given fields replaced.
  FrostNavBarStyle copyWith({
    Color? selectedColor,
    Color? unselectedColor,
    List<Color>? barGradientColors,
    Color? borderColor,
    Color? badgeColor,
    Color? badgeBorderColor,
    Color? badgeTextColor,
    Color? indicatorColor,
    Color? indicatorBorderColor,
    Color? dotColor,
    Color? dotInactiveColor,
    Color? shadowColor,
    Color? glowColor,
    double? blurSigma,
    double? height,
    double? borderRadius,
    double? borderWidth,
    double? horizontalPadding,
    double? bottomPadding,
    double? innerHorizontalPadding,
    double? innerVerticalPadding,
    double? iconSize,
    double? iconSelectedScale,
    Duration? iconScaleDuration,
    Curve? iconScaleCurve,
    double? labelFontSize,
    FontWeight? labelFontWeight,
    String? labelFontFamily,
    double? labelHeight,
    Duration? labelAnimationDuration,
    bool? showLabels,
    double? dotHeight,
    double? dotSelectedWidth,
    double? dotUnselectedWidth,
    double? dotBorderRadius,
    Duration? dotAnimationDuration,
    bool? showDot,
    double? indicatorWidthOffset,
    double? indicatorOverflow,
    double? indicatorBorderWidth,
    double? indicatorBorderRadiusOffset,
    double? indicatorDragScale,
    double? indicatorIdleScale,
    Duration? indicatorScaleDuration,
    Curve? indicatorScaleCurve,
    Duration? indicatorAnimationDuration,
    Curve? indicatorAnimationCurve,
    Duration? indicatorTransitionDuration,
    bool? showIndicator,
    double? badgeSize,
    double? badgeFontSize,
    FontWeight? badgeFontWeight,
    double? badgeBorderWidth,
    double? badgeBorderRadius,
    double? badgeOffsetTop,
    double? badgeOffsetEnd,
    double? badgeBouncePeakScale,
    Duration? badgeBounceDuration,
    double? shadowBlurRadius,
    Offset? shadowOffset,
    double? shadowSpreadRadius,
    double? glowBlurRadius,
    double? glowSpreadRadius,
    bool? enableHapticFeedback,
    bool? enableDragging,
    double? itemSpacing,
  }) {
    return FrostNavBarStyle(
      selectedColor: selectedColor ?? this.selectedColor,
      unselectedColor: unselectedColor ?? this.unselectedColor,
      barGradientColors: barGradientColors ?? this.barGradientColors,
      borderColor: borderColor ?? this.borderColor,
      badgeColor: badgeColor ?? this.badgeColor,
      badgeBorderColor: badgeBorderColor ?? this.badgeBorderColor,
      badgeTextColor: badgeTextColor ?? this.badgeTextColor,
      indicatorColor: indicatorColor ?? this.indicatorColor,
      indicatorBorderColor: indicatorBorderColor ?? this.indicatorBorderColor,
      dotColor: dotColor ?? this.dotColor,
      dotInactiveColor: dotInactiveColor ?? this.dotInactiveColor,
      shadowColor: shadowColor ?? this.shadowColor,
      glowColor: glowColor ?? this.glowColor,
      blurSigma: blurSigma ?? this.blurSigma,
      height: height ?? this.height,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      horizontalPadding: horizontalPadding ?? this.horizontalPadding,
      bottomPadding: bottomPadding ?? this.bottomPadding,
      innerHorizontalPadding:
          innerHorizontalPadding ?? this.innerHorizontalPadding,
      innerVerticalPadding: innerVerticalPadding ?? this.innerVerticalPadding,
      iconSize: iconSize ?? this.iconSize,
      iconSelectedScale: iconSelectedScale ?? this.iconSelectedScale,
      iconScaleDuration: iconScaleDuration ?? this.iconScaleDuration,
      iconScaleCurve: iconScaleCurve ?? this.iconScaleCurve,
      labelFontSize: labelFontSize ?? this.labelFontSize,
      labelFontWeight: labelFontWeight ?? this.labelFontWeight,
      labelFontFamily: labelFontFamily ?? this.labelFontFamily,
      labelHeight: labelHeight ?? this.labelHeight,
      labelAnimationDuration:
          labelAnimationDuration ?? this.labelAnimationDuration,
      showLabels: showLabels ?? this.showLabels,
      dotHeight: dotHeight ?? this.dotHeight,
      dotSelectedWidth: dotSelectedWidth ?? this.dotSelectedWidth,
      dotUnselectedWidth: dotUnselectedWidth ?? this.dotUnselectedWidth,
      dotBorderRadius: dotBorderRadius ?? this.dotBorderRadius,
      dotAnimationDuration: dotAnimationDuration ?? this.dotAnimationDuration,
      showDot: showDot ?? this.showDot,
      indicatorWidthOffset: indicatorWidthOffset ?? this.indicatorWidthOffset,
      indicatorOverflow: indicatorOverflow ?? this.indicatorOverflow,
      indicatorBorderWidth: indicatorBorderWidth ?? this.indicatorBorderWidth,
      indicatorBorderRadiusOffset:
          indicatorBorderRadiusOffset ?? this.indicatorBorderRadiusOffset,
      indicatorDragScale: indicatorDragScale ?? this.indicatorDragScale,
      indicatorIdleScale: indicatorIdleScale ?? this.indicatorIdleScale,
      indicatorScaleDuration:
          indicatorScaleDuration ?? this.indicatorScaleDuration,
      indicatorScaleCurve: indicatorScaleCurve ?? this.indicatorScaleCurve,
      indicatorAnimationDuration:
          indicatorAnimationDuration ?? this.indicatorAnimationDuration,
      indicatorAnimationCurve:
          indicatorAnimationCurve ?? this.indicatorAnimationCurve,
      indicatorTransitionDuration:
          indicatorTransitionDuration ?? this.indicatorTransitionDuration,
      showIndicator: showIndicator ?? this.showIndicator,
      badgeSize: badgeSize ?? this.badgeSize,
      badgeFontSize: badgeFontSize ?? this.badgeFontSize,
      badgeFontWeight: badgeFontWeight ?? this.badgeFontWeight,
      badgeBorderWidth: badgeBorderWidth ?? this.badgeBorderWidth,
      badgeBorderRadius: badgeBorderRadius ?? this.badgeBorderRadius,
      badgeOffsetTop: badgeOffsetTop ?? this.badgeOffsetTop,
      badgeOffsetEnd: badgeOffsetEnd ?? this.badgeOffsetEnd,
      badgeBouncePeakScale: badgeBouncePeakScale ?? this.badgeBouncePeakScale,
      badgeBounceDuration: badgeBounceDuration ?? this.badgeBounceDuration,
      shadowBlurRadius: shadowBlurRadius ?? this.shadowBlurRadius,
      shadowOffset: shadowOffset ?? this.shadowOffset,
      shadowSpreadRadius: shadowSpreadRadius ?? this.shadowSpreadRadius,
      glowBlurRadius: glowBlurRadius ?? this.glowBlurRadius,
      glowSpreadRadius: glowSpreadRadius ?? this.glowSpreadRadius,
      enableHapticFeedback: enableHapticFeedback ?? this.enableHapticFeedback,
      enableDragging: enableDragging ?? this.enableDragging,
      itemSpacing: itemSpacing ?? this.itemSpacing,
    );
  }
}
