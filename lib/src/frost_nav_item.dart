import 'package:flutter/widgets.dart';

/// Describes a single tab destination in a [FrostNavBar].
///
/// Each item has an [icon] widget, a [label], and an optional [badgeCount]
/// to display a notification badge.
///
/// ```dart
/// FrostNavItem(
///   icon: Icon(Icons.home),
///   label: 'Home',
/// )
/// ```
class FrostNavItem {
  /// Creates a navigation item.
  ///
  /// [icon] is the widget displayed as the tab icon. Can be any widget:
  /// [Icon], [SvgPicture], [Image], etc.
  ///
  /// [label] is the text shown below the icon when the tab is selected.
  ///
  /// [activeIcon] is an optional alternative icon shown when the tab is
  /// selected. Falls back to [icon] if not provided.
  ///
  /// [badgeCount] shows a notification badge when greater than 0.
  const FrostNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.badgeCount = 0,
  });

  /// The icon widget to display. Supports any widget.
  final Widget icon;

  /// Optional icon to show when the tab is selected.
  final Widget? activeIcon;

  /// The label text displayed below the icon when selected.
  final String label;

  /// Badge count. Displays a badge when > 0. Shows "99+" for values > 99.
  final int badgeCount;
}
