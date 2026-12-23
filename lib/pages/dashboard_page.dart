import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/pages/bottom_pages/add_plan_page.dart';
import 'package:mytreknepal/pages/bottom_pages/chat_page.dart';
import 'package:mytreknepal/pages/bottom_pages/home_page.dart';
import 'package:mytreknepal/pages/bottom_pages/my_trips_page.dart';
import 'package:mytreknepal/pages/bottom_pages/profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final _pages = const <Widget>[
    HomePage(),
    MyTripsPage(),
    AddPlanPage(),
    ChatPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      // Lets the pages continue behind the see-through bar
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(bottom: 16),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            // Blurs whatever is behind the bar, for the glass look
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: NavigationBar(
                height: 72,
                backgroundColor: Colors.white.withValues(alpha: 0.7),
                indicatorColor: primary.withValues(alpha: 0.12),
                selectedIndex: _currentIndex,
                onDestinationSelected: (i) => setState(() => _currentIndex = i),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.home),
                    selectedIcon: Icon(Icons.home, color: primary),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.map),
                    selectedIcon: Icon(Icons.map, color: primary),
                    label: 'My Trips',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.add_circle),
                    selectedIcon: Icon(Icons.add_circle, color: primary),
                    label: 'Add Plan',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.chat_bubble),
                    selectedIcon: Icon(Icons.chat_bubble, color: primary),
                    label: 'Chat',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.person),
                    selectedIcon: Icon(Icons.person, color: primary),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
