import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/pages/auth/login_page.dart';
import 'package:mytreknepal/widgets/buttons/button_widget.dart';
import 'package:mytreknepal/widgets/cards/onboarding_slide_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  void previousPage() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  void openLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final Color primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: Column(
        children: [
          // Photo with the skip button on top
          Container(
            height: screenHeight * 0.45,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bouddha.png'),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: TextButton(
                    onPressed: openLogin,
                    style: TextButton.styleFrom(backgroundColor: Colors.white),
                    child: const Text('Skip'),
                  ),
                ),
              ),
            ),
          ),

          // Slides
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: (page) {
                setState(() {
                  currentPage = page;
                });
              },
              children: const [
                OnboardingSlideWidget(
                  icon: Icons.edit_note,
                  title: 'Plan & Post Your Trek',
                  description: 'Trekkers plan their trek and post it. Guides browse the posted treks and find ones they like.',
                ),
                OnboardingSlideWidget(
                  icon: Icons.chat_bubble_outline,
                  title: 'Chat & Negotiate',
                  description: 'Talk directly with each other, discuss the plan and agree on a fair price.',
                ),
                OnboardingSlideWidget(
                  icon: Icons.star_outline,
                  title: 'Trek, Rate & Review',
                  description: 'Go on your trek together, then rate and review each other to help the community.',
                ),
              ],
            ),
          ),

          // Page dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 0; i < 3; i++)
                Container(
                  width: i == currentPage ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == currentPage ? primary : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),

          // Buttons
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  if (currentPage > 0)
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: TextButton(
                        onPressed: previousPage,
                        child: const Text('Previous'),
                      ),
                    ),
                  Expanded(
                    child: ButtonWidget(
                      text: currentPage == 2 ? 'Get started' : 'Next',
                      onPressed: currentPage == 2 ? openLogin : nextPage,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
