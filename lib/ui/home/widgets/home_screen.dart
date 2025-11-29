import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:magic/ui/cards/widgets/cards_screen.dart';
import 'package:magic/ui/cards/view_model/cards_view_model.dart';
import 'package:magic/ui/core/ui/navbar.dart';
import 'package:magic/ui/core/ui/side_menu.dart';
import 'package:magic/ui/decks/view_model/decks_view_model.dart';
import 'package:magic/ui/decks/widgets/decks_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late final List<NavigationItem> _navigationItems;

  @override
  void initState() {
    super.initState();
    _navigationItems = [
      NavigationItem(
        destination: const NavigationDestination(
          selectedIcon: Icon(Icons.home),
          icon: Icon(Icons.home_outlined),
          label: 'Home',
        ),
        screen: _HomePlaceHolder(),
      ),
      NavigationItem(
        destination: NavigationDestination(
          selectedIcon: Icon(FontAwesomeIcons.layerGroup),
          icon: Icon(FontAwesomeIcons.layerGroup),
          label: 'Decks',
        ),
        screen: DecksScreen(viewModel: context.read<DecksViewModel>()),
      ),
      NavigationItem(
        destination: NavigationDestination(
          selectedIcon: Icon(Icons.style),
          icon: Icon(Icons.style_outlined),
          label: 'Cards',
        ),
        screen: CardsScreen(viewModel: context.read<CardsViewModel>()),
      ),
    ];
  }

  void _onDestinationSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(child: _navigationItems[_currentIndex].screen),
      ),
      appBar: AppBar(),
      drawer: SideMenu(),
      bottomNavigationBar: Navbar(
        items: _navigationItems,
        currentIndex: _currentIndex,
        onDestinationSelected: _onDestinationSelected,
      ),
    );
  }
}

class _HomePlaceHolder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Icon(Icons.home));
  }
}
