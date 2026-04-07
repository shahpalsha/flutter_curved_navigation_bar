import 'package:flutter/material.dart';

import 'curved_navigation_animation.dart';
import 'curved_navigation_controller.dart';
import 'curved_navigation_item.dart';
import 'curved_navigation_painter.dart';

class FlutterCurvedNavigationBar extends StatefulWidget {
  final List<CurvedNavigationItem> items;
  final CurvedNavigationController? controller;
  final ValueChanged<int>? onTap;
  final int initialIndex;
  final Color barColor;
  final Color selectedItemColor;
  final Color unselectedItemColor;
  final double height;
  final CurvedNavigationAnimation animation;

  const FlutterCurvedNavigationBar({
    super.key,
    required this.items,
    this.controller,
    this.onTap,
    this.initialIndex = 0,
    this.barColor = const Color(0xFF009688),
    this.selectedItemColor = Colors.white,
    this.unselectedItemColor = Colors.white70,
    this.height = 85,
    this.animation = const CurvedNavigationAnimation(),
  }) : assert(items.length >= 2);

  @override
  State<FlutterCurvedNavigationBar> createState() =>
      _FlutterCurvedNavigationBarState();
}

class _FlutterCurvedNavigationBarState
    extends State<FlutterCurvedNavigationBar> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.controller?.index ?? widget.initialIndex;

    widget.controller?.addListener(() {
      if (mounted) {
        setState(() {
          selectedIndex = widget.controller!.index;
        });
      }
    });
  }

  void onItemTap(int index) {
    setState(() {
      selectedIndex = index;
    });

    widget.controller?.changeIndex(index);
    widget.onTap?.call(index);
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height + 15,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: CurvedNavigationPainter(
                color: widget.barColor,
              ),
            ),
          ),
          Row(
            children: List.generate(
              widget.items.length,
                  (index) {
                final item = widget.items[index];
                final isSelected = selectedIndex == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => onItemTap(index),
                    behavior: HitTestBehavior.translucent,
                    child: AnimatedContainer(
                      duration: widget.animation.duration,
                      curve: widget.animation.curve,
                      height: widget.height,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            duration: widget.animation.duration,
                            curve: widget.animation.curve,
                            padding: EdgeInsets.all(isSelected ? 10 : 8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? widget.selectedItemColor.withOpacity(0.15)
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                            ),
                            child: IconTheme(
                              data: IconThemeData(
                                color: isSelected
                                    ? widget.selectedItemColor
                                    : widget.unselectedItemColor,
                                size: isSelected ? 28 : 22,
                              ),
                              child: item.icon,
                            ),
                          ),
                          if (item.label != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              item.label!,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isSelected
                                    ? widget.selectedItemColor
                                    : widget.unselectedItemColor,
                                fontSize: 11,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}