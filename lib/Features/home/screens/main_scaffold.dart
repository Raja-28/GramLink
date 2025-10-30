import 'package:flutter/material.dart';

// Import all the main screens for the app
import 'home_screen.dart';
import '../../shops/screens/shops_screen.dart';
import '../../profiles/screens/profile_screen.dart';
import '../../create/screens/create_listing_launcher_screen.dart';

// The "Activity" screen's body. Note it is no longer a full Scaffold widget.
class ActivityScreenBody extends StatelessWidget {
  const ActivityScreenBody({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Notifications, order statuses, messages"));
  }
}

/// This widget is the main scaffold for the app, now with a central FAB.
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  // The list of main screens. Note that only HomeScreen is a full Scaffold now.
  // The others are just the body content.
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    ShopsScreen(),
    ActivityScreenBody(),
    ProfileScreen(),
  ];

  // A list of titles for the simple AppBars.
  static const List<String> _widgetTitles = <String>[
    'Home', // This won't be used, as HomeScreen has its own AppBar
    'Commerce',
    'Activity Feed',
    'My Profile',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openCreateLauncher() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CreateListingLauncherScreen(),
        fullscreenDialog: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // We conditionally build the AppBar based on the selected screen.
    final bool showSimpleAppBar = _selectedIndex != 0;

    return Scaffold(
      // Only build an AppBar for the screens that don't have their own.
      appBar: showSimpleAppBar
          ? AppBar(title: Text(_widgetTitles[_selectedIndex]))
          : null,
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openCreateLauncher,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _buildNavItem(icon: Icons.map_outlined, label: 'Home', index: 0),
            _buildNavItem(icon: Icons.store_outlined, label: 'Commerce', index: 1),
            const SizedBox(width: 40), // The space for the FAB
            _buildNavItem(icon: Icons.notifications_outlined, label: 'Activity', index: 2),
            _buildNavItem(icon: Icons.person_outline, label: 'Profile', index: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final isSelected = _selectedIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey,
      ),
      onPressed: () => _onItemTapped(index),
      tooltip: label,
    );
  }
}
