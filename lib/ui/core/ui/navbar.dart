import 'package:flutter/material.dart';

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
    return NavigationBar(
      onDestinationSelected: onDestinationSelected,
      selectedIndex: currentIndex,
      destinations: items.map((item) => item.destination).toList(),
    );
  }
}

class NavigationItem {
  final NavigationDestination destination;
  final Widget screen;

  const NavigationItem({
    required this.destination,
    required this.screen,
  });
}