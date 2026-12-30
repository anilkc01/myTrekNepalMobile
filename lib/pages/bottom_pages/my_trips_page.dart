import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/widgets/cards/my_trip_card_widget.dart';

// Design only: sample trips.
class MyTripsPage extends StatelessWidget {
  const MyTripsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    // Height of the floating nav bar, so it does not cover the last card
    final double navBarHeight = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'My Trips',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: primary,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16, 20, 16, navBarHeight + 8),
        children: const [
          MyTripCardWidget(
            title: 'Dhorpatan Hunting Reserve Trek',
            location: 'Baglung, Nepal',
            date: '3 Jan 2027',
            budget: 'USD 120',
            status: 'Guide: Maya Gurung',
          ),
          MyTripCardWidget(
            title: 'Annapurna Base Camp Trek',
            location: 'Kaski, Nepal',
            date: '14 Mar 2027',
            budget: 'USD 350',
            status: 'Waiting for guides',
          ),
          MyTripCardWidget(
            title: 'Mardi Himal Trek',
            location: 'Kaski, Nepal',
            date: '20 Oct 2026',
            budget: 'USD 180',
            status: 'Completed',
          ),
        ],
      ),
    );
  }
}
