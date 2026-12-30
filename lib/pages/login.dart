import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warungpos/colors.dart';
import 'package:warungpos/components/components.dart';
import 'package:warungpos/pages/main.dart';
import 'package:warungpos/pages/register.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 4,
                  children: [
                    HeadingText(text: 'Welcome', color: AppColors.primary),
                    RegularText(text: 'Hi, please login to continue'),
                    //SizedBox(height: 10),

                    SizedBox(
                      height: 250,
                      width: double.infinity,
                      child: Image.asset(
                        'assets/images/Sign_In_02.png',
                        fit: BoxFit.contain,
                      ),
                    ),

                    //SizedBox(height: 10),
                    RegularFormInput(
                      controller: emailController,
                      hintText: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value != null) {
                          if (value.isEmpty) {
                            return 'Please insert your email address';
                          } else if (!value.contains('@')) {
                            return 'Invalid format';
                          }
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 8),

                    PasswordFormInput(
                      controller: passwordController,
                      hintText: 'Password',
                      validator: (value) {
                        if (value != null) {
                          if (value.isEmpty) {
                            return 'Please insert your password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
                            return 'Must contain at least one uppercase letter';
                          } else if (!RegExp(r'[a-z]').hasMatch(value)) {
                            return 'Must contain at least one lowercase letter';
                          } else if (!RegExp(r'[0-9]').hasMatch(value)) {
                            return 'Must contain at least one number';
                          } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]')
                              .hasMatch(value)) {
                            return 'Must contain at least one special character';
                          }
                        }
                        return null;
                      },
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            // Handle sign up logic here
                          },
                          child: Text(
                            'Forgot password?',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState?.validate() == true) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MainPage(initialIndex: 0),
                              ),
                              (_) => false,
                            );
                          } else {
                            //print('Tidak berhasil');
                          }
                          // Handle login logic here
                        },
                        child: RegularText(
                          text: 'Login',
                          color: AppColors.white,
                          size: 16,
                        ),
                      ),
                    ),
                    SizedBox(height: 26),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: Theme.of(context).textTheme.bodyMedium,
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => RegisterPage(),
                                  ),
                                );
                              },
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
