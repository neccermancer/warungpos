import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warungpos/colors.dart';
import 'package:warungpos/extensions/theme_extension.dart';
import 'package:warungpos/pages/login.dart';
import 'package:warungpos/components/components.dart';
import 'package:warungpos/pages/terms_and_conditions.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isAccept = false;
  bool errorTerm = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            spacing: 12,
            children: [
              Text('Register', style: TextStyle(color: AppColors.primary)),
            ],
          ),
        ),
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
                    RegularText(text: 'Hi, please register your new account'),
                    //SizedBox(height: 24),
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset('assets/images/User_Register_01.png'),
                    ),

                    //SizedBox(height: 24),
                    RegularFormInput(
                      controller: nameController,
                      hintText: 'Name',
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value != null) {
                          if (value.isEmpty) {
                            return 'Please insert your name ';
                          } else if (value.length < 3) {
                            return 'Name must be at least 3 characters';
                          }
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 8),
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
                      spacing: 8,
                      children: [
                        Checkbox(
                          value: isAccept,
                          onChanged: (value) {
                            setState(() {
                              isAccept = !isAccept;
                            });
                          },
                        ),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            text: "I have read and agree to your ",
                            style: context.theme.textTheme.bodyMedium,
                            children: [
                              TextSpan(
                                text: 'Terms & Conditions',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => TermsPage(),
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
                    SizedBox(height: 24),
                    RegularText(
                      text: errorTerm && !isAccept
                          ? 'Please accept the terms and conditions'
                          : '',
                      color: AppColors.danger,
                      size: 12,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (!isAccept) {
                            setState(() {
                              errorTerm = true;
                            });
                          } else {
                            if (_formKey.currentState?.validate() == true) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (_) => LoginPage()),
                                (_) => false,
                              );
                            }
                          }
                        },
                        child: RegularText(
                          text: 'Register',
                          color: AppColors.white,
                          size: 16,
                        ),
                      ),
                    ),
                    SizedBox(height: 26),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'Already have an account? ',
                        style: context.theme.textTheme.bodyMedium,
                        children: [
                          TextSpan(
                            text: 'Sign In',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LoginPage(),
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
