import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.bottomNavigationBar,
    this.floatingActionButton,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: false,
        actions: actions,
      ),
      body: SafeArea(child: body),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
    );
  }
}

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.items,
  });

  final int currentIndex;
  final List<BottomNavigationBarItem> items;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (int index) {
        final String route = _routeForIndex(currentIndex: currentIndex, tappedIndex: index);
        context.go(route);
      },
      destinations: items
          .map(
            (BottomNavigationBarItem item) => NavigationDestination(
              icon: item.icon,
              label: item.label ?? '',
            ),
          )
          .toList(),
    );
  }

  String _routeForIndex({required int currentIndex, required int tappedIndex}) {
    if (items.length == 3 && items[0].label == 'Home' && items[1].label == 'Follow-ups') {
      switch (tappedIndex) {
        case 0:
          return '/employee';
        case 1:
          return '/followups/today';
        default:
          return '/timeline/1';
      }
    }

    switch (tappedIndex) {
      case 0:
        return '/owner';
      case 1:
        return '/reassign';
      default:
        return '/reports';
    }
  }
}
