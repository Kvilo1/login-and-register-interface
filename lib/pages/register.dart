import 'package:dsw56002/pages/basic_text_from_field.dart';
import 'package:dsw56002/pages/home.dart';
import 'package:dsw56002/pages/login.dart';
import 'package:dsw56002/utils/app_colors.dart';
import 'package:dsw56002/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _onSignUpPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    String? emailError;
    String? passwordError;

    if (!email.contains('@') || !email.contains('.')) {
      emailError = 'Invalid email';
    } else if (password.length < 6) {
      passwordError = 'Password too short';
    } else if (password != confirm) {
      passwordError = 'Passwords do not match';
    }

    if (emailError != null || passwordError != null) {
      setState(() {
        _emailError = emailError;
        _passwordError = passwordError;
      });
      final message = emailError ?? passwordError!;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      return;
    }

    try {
      print('Register: saving user $email');
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', email);
      await prefs.setString('user_password', password);
      await prefs.setBool('isLoggedIn', true);

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration successful')));

      await Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const HomeView()),
      );
    } catch (e) {
      print('Register error: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: SizedBox(
                width: double.infinity,
                child: SingleChildScrollView(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                            children: [
                            const SizedBox(height: 60),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.arrow_back_ios,
                                  size: 14,
                                  color: AppColors.purpleText,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Back',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.purpleText,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.signUp,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppColors.purpleText,
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        BasicTextFormField(
                          hintText: 'Full Name',
                          icon: Icons.person_2_outlined,
                          controller: _nameController,
                        ),
                        const SizedBox(height: 16),

                        BasicTextFormField(
                          hintText: 'Email',
                          icon: Icons.email_outlined,
                          controller: _emailController,
                          errorText: _emailError,
                        ),
                        const SizedBox(height: 16),

                        BasicTextFormField(
                          hintText: 'Password',
                          icon: Icons.lock_outline,
                          obscureText: true,
                          controller: _passwordController,
                          errorText: _passwordError,
                        ),
                        const SizedBox(height: 16),

                        BasicTextFormField(
                          hintText: 'Confirm Password',
                          icon: Icons.lock_outline,
                          obscureText: true,
                          controller: _confirmController,
                        ),

                        const SizedBox(height: 60),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _onSignUpPressed,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.lightPurple,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text('Sign Up'),
                          ),
                        ),

                        const SizedBox(height: 210),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Already have an account ?',
                              style: TextStyle(fontSize: 12),
                            ),
                            const SizedBox(width: 4),
                            GestureDetector(
                                onTap: () async {
                                  await Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (context) => const LoginView(),
                                    ),
                                  );
                                },
                              child: const Text(
                                'Sing In',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.purpleText,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                              const SizedBox(height: 40),
                            ],
                        ),
                    ),
                ),
            ),
        ),
    );
  }
}
