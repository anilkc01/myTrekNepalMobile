import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/models/registration_model.dart';
import 'package:mytreknepal/pages/auth/guide_verify_page.dart';
import 'package:mytreknepal/pages/auth/login_page.dart';
import 'package:mytreknepal/pages/auth/role_selection_page.dart';
import 'package:mytreknepal/pages/dashboard/dashboard_page.dart';
import 'package:mytreknepal/widgets/buttons/button_widget.dart';
import 'package:mytreknepal/widgets/inputs/inputfield_widget.dart';
import 'package:mytreknepal/widgets/layout/top_bar_widget.dart';

class RegisterPage extends StatefulWidget {
  final UserRole role;

  const RegisterPage({super.key, required this.role});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();
  RegistrationModel registrationModel = RegistrationModel();

  bool acceptedTerms = false;
  bool showTermsError = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void signUp() {
    registrationModel.password = passwordController.text;
    bool formIsValid = formKey.currentState!.validate();

    setState(() {
      showTermsError = !acceptedTerms;
    });

    if (!formIsValid || !acceptedTerms) {
      return;
    }

    if (widget.role == UserRole.guide) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const GuideVerifyPage()),
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Color primary = Theme.of(context).colorScheme.primary;

    String roleName = 'trekker';
    if (widget.role == UserRole.guide) {
      roleName = 'guide';
    }

    return Scaffold(
      appBar: const TopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Form(
          key: formKey,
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
                'Create your account',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Enter your details to create your $roleName profile.',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 20),
              InputFieldWidget(
                label: 'Full Name',
                icon: Icons.person_outline,
                hint: 'Nicholas Eager',
                controller: nameController,
                validator: registrationModel.validateName,
              ),
              const SizedBox(height: 12),
              InputFieldWidget(
                label: 'Email address',
                icon: Icons.mail_outline,
                hint: 'nicholas@adventures.com',
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                validator: registrationModel.validateEmail,
              ),
              const SizedBox(height: 12),
              InputFieldWidget(
                label: 'Phone number',
                icon: Icons.phone_outlined,
                hint: '+977 9841234567',
                controller: phoneController,
                keyboardType: TextInputType.phone,
                validator: registrationModel.validatePhone,
              ),
              const SizedBox(height: 12),
              InputFieldWidget(
                label: 'Home City / Country',
                icon: Icons.location_on_outlined,
                hint: 'London, United Kingdom',
                controller: cityController,
                validator: registrationModel.validateCity,
              ),
              const SizedBox(height: 12),
              InputFieldWidget(
                label: 'Create Password',
                icon: Icons.lock_outline,
                hint: 'Type your new password',
                controller: passwordController,
                isPassword: true,
                validator: registrationModel.validatePassword,
              ),
              const SizedBox(height: 12),
              InputFieldWidget(
                label: 'Confirm Password',
                icon: Icons.lock_clock_outlined,
                hint: 'Re-type your password',
                controller: confirmController,
                isPassword: true,
                validator: registrationModel.validateConfirm,
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  setState(() {
                    acceptedTerms = !acceptedTerms;
                    if (acceptedTerms) {
                      showTermsError = false;
                    }
                  });
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      acceptedTerms
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      size: 20,
                      color: showTermsError ? Colors.red.shade700 : primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'I accept Terms and Conditions. By signing up I accept terms and conditions of myTrekNepal guidelines.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (showTermsError)
                Padding(
                  padding: const EdgeInsets.only(left: 30, top: 4),
                  child: Text(
                    'Please accept the Terms and Conditions',
                    style: TextStyle(fontSize: 11, color: Colors.red.shade700),
                  ),
                ),
              const SizedBox(height: 24),
              ButtonWidget(text: 'Sign Up', onPressed: signUp),
              const SizedBox(height: 20),
              Center(
                child: GestureDetector(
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
                    'Already have account?',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade800),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
