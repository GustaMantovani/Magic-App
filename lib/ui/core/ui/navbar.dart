import 'package:flutter/material.dart';
import 'package:magic/ui/core/themes/app_theme.dart';

class Navbar extends StatelessWidget {
  final List<NavigationItem> items;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  const Navbar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppTheme.magicColor.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: NavigationBar(
        onDestinationSelected: onDestinationSelected,
        selectedIndex: currentIndex,
        destinations: items.map((item) => item.destination).toList(),
        elevation: 8,
        backgroundColor: Theme.of(context).colorScheme.surface,
        indicatorColor: AppTheme.magicColor.withValues(alpha: 0.15),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 70,
        animationDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}

class NavigationItem {
  final NavigationDestination destination;
  final Widget screen;

  const NavigationItem({required this.destination, required this.screen});
}
