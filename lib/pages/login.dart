import 'package:dsw56002/pages/basic_text_from_field.dart';
import 'package:dsw56002/pages/home.dart';
import 'package:dsw56002/pages/register.dart';
import 'package:dsw56002/utils/app_colors.dart';
import 'package:dsw56002/utils/app_images.dart';
import 'package:dsw56002/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;

  static const _correctEmail = 'test@test.com';
  static const _correctPassword = '123456';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onSignInPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    String? emailError;

    if (!email.contains('@') || !email.contains('.')) {
      emailError = 'Invalid email';
    }

    if (emailError != null) {
      setState(() { _emailError = emailError; _passwordError = null; });
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final storedEmail = prefs.getString('user_email');
    final storedPassword = prefs.getString('user_password');

    final bool valid;
    if (storedEmail != null && storedPassword != null) {
      valid = email == storedEmail && password == storedPassword;
    } else {
      valid = email == _correctEmail && password == _correctPassword;
    }

    if (!valid) {
      setState(() { _emailError = null; _passwordError = 'Invalid email or password'; });
      return;
    }

    await prefs.setBool('isLoggedIn', true);

    await Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const HomeView(),
      ),
    );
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
                        Image.asset(AppImages.logo, width: 120),
                        const SizedBox(height: 40),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.signIn,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppColors.purpleText,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        BasicTextFormField(
                          hintText: 'Email or User Name',
                          icon: Icons.person_2_outlined,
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
                        const SizedBox(height: 18),
                              const Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  'Forgot Password ?',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: AppColors.purpleText,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                        const SizedBox(height: 24),
                        SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _onSignInPressed,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.lightPurple,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                padding:
                                const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text('Sign in'),
                            ),
                        ),
                              const SizedBox(height: 260),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Don't have account?",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(width: 4),
                                  GestureDetector(
                                    onTap: () async {
                                        await Navigator.push<void>(
                                          context,
                                          MaterialPageRoute<void>(
                                            builder: (context) => const RegisterView(),
                                          ),
                                        );
                                      },
                                    child: const Text(
                                      'Sign up',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.purpleText,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 32),
                            ],
                        ),
                    ),
                ),
            ),
        ),
    );
  }
}
