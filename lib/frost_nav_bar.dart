/// A premium frosted-glass bottom navigation bar for Flutter.
///
/// Features:
/// - 🧊 Glassmorphism with backdrop blur
/// - 🎯 Draggable indicator with smooth animations
/// - 🔢 Badge support with bounce animation
/// - 🌍 Full RTL/LTR support
/// - 🌙 Automatic dark/light mode
/// - 🫨 Haptic feedback
///
/// ```dart
/// import 'package:frost_nav_bar/frost_nav_bar.dart';
///
/// FrostNavBar(
///   selectedIndex: 0,
///   onTabChanged: (index) {},
///   items: [
///     FrostNavItem(icon: Icon(Icons.home), label: 'Home'),
///     FrostNavItem(icon: Icon(Icons.search), label: 'Search'),
///   ],
/// )
/// ```
library frost_nav_bar;

export 'src/frost_nav_bar.dart';
export 'src/frost_nav_bar_style.dart';
export 'src/frost_nav_item.dart';
