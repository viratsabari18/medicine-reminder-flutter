import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: (index) {
        onTap(index);
        _navigateToTab(context, index);
      },
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.medication_outlined),
          activeIcon: Icon(Icons.medication),
          label: 'Medicines',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history_outlined),
          activeIcon: Icon(Icons.history),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          activeIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }

  void _navigateToTab(BuildContext context, int index) {
    switch (index) {
      case 0:
        if (GoRouter.of(context).routeInformationProvider.value.uri.path != '/dashboard') {
          context.go('/dashboard');
        }
        break;
      case 1:
        if (GoRouter.of(context).routeInformationProvider.value.uri.path != '/medicines') {
          context.go('/medicines');
        }
        break;
      case 2:
        if (GoRouter.of(context).routeInformationProvider.value.uri.path != '/history') {
          context.go('/history');
        }
        break;
      case 3:
        if (GoRouter.of(context).routeInformationProvider.value.uri.path != '/settings') {
          context.go('/settings');
        }
        break;
    }
  }
}