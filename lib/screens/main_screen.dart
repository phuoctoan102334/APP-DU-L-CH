import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import 'explore/explore_screen.dart';
import 'chat/chat_screen.dart';
import 'notifications/notifications_screen.dart';
import 'mytrips/my_trips_current.dart';
import 'profile/profile_setting.dart';

class PrimaryNavigation extends StatefulWidget {
  const PrimaryNavigation({super.key});

  @override
  State<PrimaryNavigation> createState() => _PrimaryNavigationState();
}

class _PrimaryNavigationState extends State<PrimaryNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DiscoveryView(),
    const JourneysMainView(),
    const InboxView(),
    const AlertsView(),
    const AccountSettingsView(),
  ];

  void _handleTabSelection(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _handleTabSelection,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ThemePalette.primary,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            activeIcon: Icon(Icons.location_on),
            label: "My Trips",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: "Chats",
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text('2'),
              child: Icon(Icons.notifications_none),
            ),
            activeIcon: Badge(
              label: Text('2'),
              child: Icon(Icons.notifications),
            ),
            label: "Notifications",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
