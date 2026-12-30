import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/pages/auth/login_page.dart';
import 'package:mytreknepal/pages/dashboard/dashboard_page.dart';
import 'package:mytreknepal/widgets/buttons/button_widget.dart';
import 'package:mytreknepal/widgets/inputs/upload_box_widget.dart';
import 'package:mytreknepal/widgets/layout/top_bar_widget.dart';

class GuideVerifyPage extends StatelessWidget {
  const GuideVerifyPage({super.key});

  @override
  Widget build(BuildContext context) {
    Color primary = Theme.of(context).colorScheme.primary;
    TextStyle labelStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: primary,
    );

    return Scaffold(
      appBar: const TopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 8),
            Text(
              'Verify your Identity',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Upload your photo, ID card and Guide License',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 20),
            Text('1. Official Portrait Photo', style: labelStyle),
            const SizedBox(height: 6),
            UploadBoxWidget(
              icon: Icons.cloud_upload_outlined,
              title: 'Drag or Tap to upload your Image',
              subtitle: 'JPG or PNG, max 5MB (Passport style clear face)',
              onTap: () {},
            ),
            const SizedBox(height: 16),
            Text('2. Nepali Citizenship / ID Card', style: labelStyle),
            const SizedBox(height: 6),
            UploadBoxWidget(
              icon: Icons.badge_outlined,
              title: 'Drag or Tap to upload your Citizenship',
              subtitle: 'Front & back clear photo or PDF scan',
              onTap: () {},
            ),
            const SizedBox(height: 16),
            Text('3. Government Trekking Guide License', style: labelStyle),
            const SizedBox(height: 6),
            UploadBoxWidget(
              icon: Icons.card_membership,
              title: 'Drag or Tap to upload your Guide License',
              subtitle:
                  'Issued by NATHM or Nepal Mountaineering Association (NMA)',
              onTap: () {},
            ),
            const SizedBox(height: 24),
            ButtonWidget(
              text: 'Upload & Submit Application',
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardPage(),
                  ),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 16),
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  Text(
                    'Already verified? ',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                        (route) => false,
                      );
                    },
                    child: Text(
                      'Login here',
                      style: TextStyle(
                        fontSize: 12,
                        color: primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
