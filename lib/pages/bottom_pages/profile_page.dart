import 'package:material_ui/material_ui.dart';

// Design only: the details are samples and the options do nothing yet.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    // Height of the floating nav bar, so it does not cover the last row
    final double navBarHeight = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: navBarHeight + 24),
        child: Column(
          children: [
            // Cover photo with the profile picture over its bottom edge
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 220,
                  margin: const EdgeInsets.only(bottom: 48),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/bouddha.png'),
                      fit: BoxFit.cover,
                      alignment: Alignment(0, 0.6),
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 48,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: primary,
                    child: const Text(
                      'NE',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Nicholas Eager',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'nicholas@adventures.com',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 24),

            // Options
            ListTile(
              onTap: () {},
              contentPadding: const EdgeInsets.symmetric(horizontal: 24),
              leading: Icon(Icons.edit_outlined, color: primary),
              title: const Text('Edit profile', style: TextStyle(fontSize: 15)),
            ),
            ListTile(
              onTap: () {},
              contentPadding: const EdgeInsets.symmetric(horizontal: 24),
              leading: Icon(Icons.lock_outline, color: primary),
              title: const Text(
                'Change password',
                style: TextStyle(fontSize: 15),
              ),
            ),
            ListTile(
              onTap: () {},
              contentPadding: const EdgeInsets.symmetric(horizontal: 24),
              leading: Icon(Icons.help_outline, color: primary),
              title: const Text(
                'Help & support',
                style: TextStyle(fontSize: 15),
              ),
            ),
            ListTile(
              onTap: () {},
              contentPadding: const EdgeInsets.symmetric(horizontal: 24),
              leading: Icon(Icons.logout, color: Colors.red.shade700),
              title: Text(
                'Log out',
                style: TextStyle(fontSize: 15, color: Colors.red.shade700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
