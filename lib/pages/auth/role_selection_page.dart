import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/pages/auth/register_page.dart';
import 'package:mytreknepal/widgets/buttons/button_widget.dart';
import 'package:mytreknepal/widgets/cards/rolecard_widget.dart';
import 'package:mytreknepal/widgets/layout/top_bar_widget.dart';

enum UserRole { trekker, guide }

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage> {
  UserRole selectedRole = UserRole.trekker;

  @override
  Widget build(BuildContext context) {
    Color primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: const TopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Text(
              'How would you like to join us?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Select your role to personalize your Himalayan experience.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),

            const SizedBox(height: 24),

            RoleCardWidget(
              icon: Icons.hiking,
              title: 'I am a Trekker',
              description: 'I want to book expert guides, design custom itineraries, and discover epic Himalayan trails of Nepal.',
              features: 'Post Treks • Compare Offers • Free Access',
              featureIcon: Icons.explore_outlined,
              selected: selectedRole == UserRole.trekker,
              onTap: () {
                setState(() {
                  selectedRole = UserRole.trekker;
                });
              },
            ),

            const SizedBox(height: 14),

            RoleCardWidget(
              icon: Icons.flag,
              title: 'I am a Guide',
              description: 'I want to share my mountain expertise, lead trekking expeditions, send bids, and grow my guiding career.',
              features: 'Certified Guides • Direct Bidding • Zero Agency Cut',
              featureIcon: Icons.verified_outlined,
              selected: selectedRole == UserRole.guide,
              onTap: () {
                setState(() {
                  selectedRole = UserRole.guide;
                });
              },
            ),

            const SizedBox(height: 32),

            ButtonWidget(
              text: 'Continue',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RegisterPage(role: selectedRole),
                  ),
                );
              },
            ),
            const SizedBox(height: 28),

            Wrap(
              alignment: WrapAlignment.center,
              children: [
                Text(
                  'Already registered? ',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Log in',
                    style: TextStyle(
                      fontSize: 12,
                      color: primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
