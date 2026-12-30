import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/pages/bottom_pages/add_plan_page.dart';
import 'package:mytreknepal/pages/bottom_pages/chat_page.dart';
import 'package:mytreknepal/pages/bottom_pages/home_page.dart';
import 'package:mytreknepal/pages/bottom_pages/my_trips_page.dart';
import 'package:mytreknepal/pages/bottom_pages/profile_page.dart';
import 'package:mytreknepal/widgets/layout/trekker_navbar_widget.dart';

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
    return Scaffold(
      // Lets the pages continue behind the see-through bar
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: TrekkerNavbarWidget(
        currentIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
