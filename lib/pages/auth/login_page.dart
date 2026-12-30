import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/models/login_model.dart';
import 'package:mytreknepal/pages/auth/role_selection_page.dart';
import 'package:mytreknepal/pages/dashboard/dashboard_page.dart';
import 'package:mytreknepal/widgets/buttons/button_widget.dart';
import 'package:mytreknepal/widgets/inputs/inputfield_widget.dart';
import 'package:mytreknepal/widgets/layout/top_bar_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  LoginModel loginModel = LoginModel();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signIn() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    loginModel.email = emailController.text.trim();
    loginModel.password = passwordController.text;

    if (loginModel.login()) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid email or password')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    Color primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: const TopBar(),
      body: Stack(
        children: [
          Container(
            height: screenHeight * 0.55,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bouddha.png'),
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x55FFFFFF), Colors.white],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: screenHeight * 0.3),
                  Text(
                    'Welcome Back !',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Log in to manage your treks, connect with guides, or view offers.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 28),
                  InputFieldWidget(
                    label: 'Email address',
                    icon: Icons.mail_outline,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: loginModel.validateEmail,
                  ),
                  const SizedBox(height: 20),
                  InputFieldWidget(
                    label: 'Password',
                    icon: Icons.key,
                    controller: passwordController,
                    isPassword: true,
                    validator: loginModel.validatePassword,
                    trailingLabel: GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Forgot password?',
                        style: TextStyle(
                          fontSize: 13,
                          color: primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  ButtonWidget(text: 'Sign in', onPressed: signIn),

                  const SizedBox(height: 40),

                  Center(
                    child: Wrap(
                      alignment: .center,
                      children: [
                        Text(
                          "Don't have account? ",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RoleSelectionPage(),
                              ),
                            );
                          },
                          child: Text(
                            'Register here',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
