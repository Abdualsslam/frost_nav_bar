import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'frost_nav_bar_style.dart';
import 'frost_nav_indicator.dart';
import 'frost_nav_item.dart';
import 'frost_nav_tab_item.dart';

/// A premium frosted-glass bottom navigation bar with a draggable indicator,
/// smooth animations, badge support, and full RTL compatibility.
///
/// Place this as the [Scaffold.bottomNavigationBar]:
///
/// ```dart
/// Scaffold(
///   extendBody: true,
///   bottomNavigationBar: FrostNavBar(
///     selectedIndex: _currentIndex,
///     onTabChanged: (index) => setState(() => _currentIndex = index),
///     items: [
///       FrostNavItem(icon: Icon(Icons.home), label: 'Home'),
///       FrostNavItem(icon: Icon(Icons.search), label: 'Search'),
///       FrostNavItem(
///         icon: Icon(Icons.shopping_cart),
///         label: 'Cart',
///         badgeCount: 3,
///       ),
///       FrostNavItem(icon: Icon(Icons.person), label: 'Profile'),
///     ],
///   ),
/// )
/// ```
class FrostNavBar extends StatefulWidget {
  /// Creates a frosted glass bottom navigation bar.
  ///
  /// [items] must contain at least 2 items.
  ///
  /// [selectedIndex] must be a valid index into [items].
  ///
  /// [onTabChanged] is called when the user taps a tab or drags
  /// the indicator to a new position.
  const FrostNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTabChanged,
    this.style = const FrostNavBarStyle(),
    this.badgeBounceStream,
  }) : assert(items.length >= 2, 'FrostNavBar requires at least 2 items');

  /// The list of navigation items.
  final List<FrostNavItem> items;

  /// The currently selected tab index.
  final int selectedIndex;

  /// Called when the user selects a new tab.
  final ValueChanged<int> onTabChanged;

  /// Optional visual style overrides. Defaults to [FrostNavBarStyle()].
  final FrostNavBarStyle style;

  /// Optional stream that triggers a bounce animation on badge items.
  /// Useful for "add to cart" animations.
  final Stream<void>? badgeBounceStream;

  /// Returns the total bottom inset needed to avoid overlapping with
  /// the navigation bar. Useful for adding padding to scroll views.
  static double contentBottomInset(
    BuildContext context, {
    FrostNavBarStyle style = const FrostNavBarStyle(),
  }) {
    final safeBottom = MediaQuery.of(context).padding.bottom;
    return safeBottom + style.height + 16;
  }

  @override
  State<FrostNavBar> createState() => _FrostNavBarState();
}

class _FrostNavBarState extends State<FrostNavBar>
    with TickerProviderStateMixin {
  late int _selectedIndex;
  late AnimationController _badgeBounceController;
  late Animation<double> _badgeBounceAnimation;
  StreamSubscription<void>? _badgeBounceSubscription;

  bool _isIndicatorDragging = false;
  double? _dragIndicatorStart;
  int? _dragRouteStartIndex;
  int? _activeIndicatorPointer;
  double? _lastPointerGlobalDx;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
    _setupBounceAnimation();

    _badgeBounceSubscription =
        widget.badgeBounceStream?.listen((_) {
          if (mounted) {
            _badgeBounceController.forward(from: 0.0);
          }
        });
  }

  void _setupBounceAnimation() {
    final peakScale = widget.style.badgeBouncePeakScale;

    _badgeBounceController = AnimationController(
      vsync: this,
      duration: widget.style.badgeBounceDuration,
    );

    _badgeBounceAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: peakScale)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: peakScale, end: 1.0)
            .chain(CurveTween(curve: Curves.bounceOut)),
        weight: 50,
      ),
    ]).animate(_badgeBounceController);
  }

  @override
  void didUpdateWidget(covariant FrostNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex &&
        widget.selectedIndex != _selectedIndex) {
      setState(() {
        _selectedIndex = widget.selectedIndex;
      });
      _setIndicatorDragging(false);
    }

    // Rebuild bounce animation if style changed
    if (oldWidget.style.badgeBouncePeakScale !=
            widget.style.badgeBouncePeakScale ||
        oldWidget.style.badgeBounceDuration !=
            widget.style.badgeBounceDuration) {
      _badgeBounceController.dispose();
      _setupBounceAnimation();
    }

    // Rebind stream if changed
    if (oldWidget.badgeBounceStream != widget.badgeBounceStream) {
      _badgeBounceSubscription?.cancel();
      _badgeBounceSubscription =
          widget.badgeBounceStream?.listen((_) {
            if (mounted) {
              _badgeBounceController.forward(from: 0.0);
            }
          });
    }
  }

  @override
  void dispose() {
    _badgeBounceSubscription?.cancel();
    _badgeBounceController.dispose();
    super.dispose();
  }

  void _setIndicatorDragging(bool isDragging) {
    if (_isIndicatorDragging == isDragging) return;
    setState(() {
      _isIndicatorDragging = isDragging;
    });
  }

  double _indicatorStartForIndex(int index, double itemWidth) {
    return (itemWidth * index) + 4;
  }

  int _indicatorIndexFromStart(
    double indicatorStart,
    double itemWidth,
    int itemCount,
  ) {
    final normalized = (indicatorStart - 4) / itemWidth;
    return normalized.round().clamp(0, itemCount - 1);
  }

  void _navigateToIndex(
    int index, {
    required int fromIndex,
  }) {
    if (widget.selectedIndex == index) return;

    _setIndicatorDragging(false);
    if (_selectedIndex != index) {
      setState(() {
        _selectedIndex = index;
      });
    }

    if (widget.style.enableHapticFeedback) {
      HapticFeedback.selectionClick();
    }

    widget.onTabChanged(index);
  }

  void _onItemTapped(int index) {
    _navigateToIndex(index, fromIndex: widget.selectedIndex);
  }

  // --- Drag handling ---

  void _onIndicatorDragStart(double itemWidth) {
    if (!widget.style.enableDragging) return;
    _dragRouteStartIndex = widget.selectedIndex;
    _setIndicatorDragging(true);
    setState(() {
      _dragIndicatorStart = _indicatorStartForIndex(_selectedIndex, itemWidth);
    });
  }

  void _onIndicatorDragUpdate(
    DragUpdateDetails details,
    double itemWidth,
    int itemCount,
  ) {
    if (!widget.style.enableDragging) return;
    if (_dragIndicatorStart == null) return;

    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final directionalDx = isRtl ? -details.delta.dx : details.delta.dx;

    const minStart = 4.0;
    final maxStart =
        _indicatorStartForIndex(itemCount - 1, itemWidth).toDouble();
    final nextStart =
        (_dragIndicatorStart! + directionalDx).clamp(minStart, maxStart);
    final previewIndex = _indicatorIndexFromStart(
      nextStart,
      itemWidth,
      itemCount,
    );

    setState(() {
      _dragIndicatorStart = nextStart;
      _selectedIndex = previewIndex;
    });
  }

  void _onIndicatorDragEnd(double itemWidth, int itemCount) {
    final targetIndex = _indicatorIndexFromStart(
      _dragIndicatorStart ??
          _indicatorStartForIndex(_selectedIndex, itemWidth),
      itemWidth,
      itemCount,
    );
    final fromIndex = _dragRouteStartIndex ?? widget.selectedIndex;

    setState(() {
      _dragIndicatorStart = null;
      _dragRouteStartIndex = null;
      _selectedIndex = targetIndex;
    });

    _setIndicatorDragging(false);
    _navigateToIndex(targetIndex, fromIndex: fromIndex);
  }

  void _onIndicatorDragCancel() {
    setState(() {
      _dragIndicatorStart = null;
      _dragRouteStartIndex = null;
      _selectedIndex = widget.selectedIndex;
    });
    _setIndicatorDragging(false);
  }

  void _onIndicatorPointerDown(PointerDownEvent event, double itemWidth) {
    if (!widget.style.enableDragging) return;
    if (_activeIndicatorPointer != null) return;
    _activeIndicatorPointer = event.pointer;
    _lastPointerGlobalDx = event.position.dx;
    _onIndicatorDragStart(itemWidth);
  }

  void _onIndicatorPointerMove(
    PointerMoveEvent event,
    double itemWidth,
    int itemCount,
  ) {
    if (_activeIndicatorPointer != event.pointer) return;
    final previousDx = _lastPointerGlobalDx;
    if (previousDx == null) {
      _lastPointerGlobalDx = event.position.dx;
      return;
    }

    final deltaX = event.position.dx - previousDx;
    _lastPointerGlobalDx = event.position.dx;

    final details = DragUpdateDetails(
      globalPosition: event.position,
      localPosition: event.localPosition,
      delta: Offset(deltaX, 0),
    );
    _onIndicatorDragUpdate(details, itemWidth, itemCount);
  }

  void _onIndicatorPointerUp(
    PointerUpEvent event,
    double itemWidth,
    int itemCount,
  ) {
    if (_activeIndicatorPointer != event.pointer) return;
    _activeIndicatorPointer = null;
    _lastPointerGlobalDx = null;
    _onIndicatorDragEnd(itemWidth, itemCount);
  }

  void _onIndicatorPointerCancel(PointerCancelEvent event) {
    if (_activeIndicatorPointer != event.pointer) return;
    _activeIndicatorPointer = null;
    _lastPointerGlobalDx = null;
    _onIndicatorDragCancel();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final style = widget.style;
    final items = widget.items;

    // Resolve colors from style or theme defaults
    final selectedColor =
        style.selectedColor ?? (isDark ? Colors.white : colorScheme.primary);
    final unselectedColor =
        style.unselectedColor ??
        (isDark ? const Color(0xFF8E8E93) : const Color(0xFF868A96));
    final indicatorColor =
        style.indicatorColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.12)
            : selectedColor.withValues(alpha: 0.1));

    final barTopColor = style.barGradientColors != null
        ? style.barGradientColors![0]
        : (isDark
            ? const Color(0xFF4B4C50).withValues(alpha: 0.72)
            : Colors.white.withValues(alpha: 0.76));
    final barBottomColor = style.barGradientColors != null
        ? style.barGradientColors![1]
        : (isDark
            ? const Color(0xFF313238).withValues(alpha: 0.64)
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.68));
    final borderColor =
        style.borderColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.85));
    final resolvedShadowColor =
        style.shadowColor ??
        (isDark ? Colors.black : Colors.grey).withValues(
          alpha: isDark ? 0.32 : 0.2,
        );
    final resolvedGlowColor =
        style.glowColor ??
        selectedColor.withValues(alpha: isDark ? 0.09 : 0.06);

    final innerPad = style.innerHorizontalPadding ??
        (style.horizontalPadding * 0.5);

    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(
        left: style.horizontalPadding,
        right: style.horizontalPadding,
        bottom: style.bottomPadding,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final safeSelectedIndex = _selectedIndex.clamp(
            0,
            items.length - 1,
          );
          final innerWidth = (constraints.maxWidth - innerPad).toDouble();
          final itemWidth = innerWidth / items.length;
          final indicatorWidth = itemWidth - style.indicatorWidthOffset;
          final startWhenIdle =
              innerPad / 2 +
              _indicatorStartForIndex(safeSelectedIndex, itemWidth);
          final currentDragStart = _dragIndicatorStart;
          final indicatorStart =
              (innerPad / 2 +
                      (currentDragStart ??
                          _indicatorStartForIndex(
                            safeSelectedIndex,
                            itemWidth,
                          )))
                  .clamp(
                    innerPad / 2 + 4,
                    innerPad / 2 +
                        _indicatorStartForIndex(
                          items.length - 1,
                          itemWidth,
                        ),
                  )
                  .toDouble();
          final movementDuration = currentDragStart == null
              ? style.indicatorAnimationDuration
              : Duration.zero;
          final movementCurve = currentDragStart == null
              ? style.indicatorAnimationCurve
              : Curves.linear;

          final indicatorBody = Listener(
            behavior: HitTestBehavior.translucent,
            onPointerDown: (event) =>
                _onIndicatorPointerDown(event, itemWidth),
            onPointerMove: (event) => _onIndicatorPointerMove(
              event,
              itemWidth,
              items.length,
            ),
            onPointerUp: (event) => _onIndicatorPointerUp(
              event,
              itemWidth,
              items.length,
            ),
            onPointerCancel: _onIndicatorPointerCancel,
            child: AnimatedScale(
              duration: style.indicatorScaleDuration,
              curve: style.indicatorScaleCurve,
              scale: _isIndicatorDragging
                  ? style.indicatorDragScale
                  : style.indicatorIdleScale,
              child: FrostNavIndicator(
                indicatorWidth: indicatorWidth,
                isDark: isDark,
                selectedColor: selectedColor,
                indicatorColor: indicatorColor,
                isDragging: _isIndicatorDragging,
                style: style,
              ),
            ),
          );

          return Stack(
            clipBehavior: Clip.none,
            children: [
              // --- Glass bar ---
              ClipRRect(
                borderRadius: BorderRadius.circular(style.borderRadius),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: style.blurSigma,
                    sigmaY: style.blurSigma,
                  ),
                  child: Container(
                    height: style.height,
                    padding: EdgeInsets.symmetric(
                      horizontal: innerPad,
                      vertical: style.innerVerticalPadding,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [barTopColor, barBottomColor],
                      ),
                      borderRadius:
                          BorderRadius.circular(style.borderRadius),
                      border: Border.all(
                        color: borderColor,
                        width: style.borderWidth,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: resolvedShadowColor,
                          blurRadius: style.shadowBlurRadius,
                          offset: style.shadowOffset,
                          spreadRadius: style.shadowSpreadRadius,
                        ),
                        BoxShadow(
                          color: resolvedGlowColor,
                          blurRadius: style.glowBlurRadius,
                          spreadRadius: style.glowSpreadRadius,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        for (int i = 0; i < items.length; i++)
                          FrostNavTabItem(
                            item: items[i],
                            index: i,
                            isSelected: _selectedIndex == i,
                            selectedColor: selectedColor,
                            unselectedColor: unselectedColor,
                            colorScheme: colorScheme,
                            style: style,
                            badgeBounceAnimation:
                                items[i].badgeCount > 0
                                    ? _badgeBounceAnimation
                                    : null,
                            onTap: () => _onItemTapped(i),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              // --- Indicator ---
              if (style.showIndicator) ...[
                if (currentDragStart == null)
                  AnimatedPositionedDirectional(
                    duration: movementDuration,
                    curve: movementCurve,
                    start: startWhenIdle,
                    top: -style.indicatorOverflow,
                    bottom: -style.indicatorOverflow,
                    child: indicatorBody,
                  )
                else
                  PositionedDirectional(
                    start: indicatorStart,
                    top: -style.indicatorOverflow,
                    bottom: -style.indicatorOverflow,
                    child: indicatorBody,
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
