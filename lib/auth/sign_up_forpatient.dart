import 'package:flutter/material.dart';
import 'package:tryiak/app_theme.dart';
import 'package:tryiak/auth/sign_in.dart';
import 'package:tryiak/services/subabase_service.dart';
import 'package:tryiak/utilis.dart';

class SignUpForpatient extends StatefulWidget {
  static const String routeName = "/signUpPatient";

  @override
  State<SignUpForpatient> createState() => _SignUpForPatientState();
}

class _SignUpForPatientState extends State<SignUpForpatient> {
  bool acceptTerms = false;
  bool isPasswordVisible = false;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.gray,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    buildLabel("Username"),
                    TextFormField(
                      controller: usernameController,
                      decoration: const InputDecoration(
                        hintText: "Your username",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Username is required";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    buildLabel("Email"),
                    TextFormField(
                      controller: emailController,
                      decoration: const InputDecoration(hintText: "Your email"),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            !value.contains('@gmail.com')) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    buildLabel("Password"),
                    TextFormField(
                      controller: passwordController,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        hintText: "Password",
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.length < 8) {
                          return "Password must be at least 8 characters";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 25),

                    Row(
                      children: [
                        Checkbox(
                          value: acceptTerms,
                          activeColor: AppTheme.green,
                          onChanged: (value) {
                            setState(() {
                              acceptTerms = value ?? false;
                            });
                          },
                        ),
                        const Expanded(
                          child: Text(
                            "I accept the terms and privacy policy",
                            style: TextStyle(
                              color: AppTheme.gray,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: screenSize.height * 0.06,
                      child: ElevatedButton(
                        onPressed: _signUp,
                        child: const Text("Sign Up"),
                      ),
                    ),
                    const SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account? ",
                          style: TextStyle(
                            color: Color(0xFF000000),
                            fontSize: 16,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(
                              context,
                            ).pushReplacementNamed(SignIn.routeName);
                          },
                          child: const Text(
                            "Sign in",
                            style: TextStyle(
                              color: AppTheme.green,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                              decorationColor: AppTheme.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: AppTheme.gray,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    if (!acceptTerms) {
      Utilis.showErrorMessage("Please accept the terms first");
      return;
    }

    final response = await SupabaseService.signUp(
      email: emailController.text,
      password: passwordController.text,
      username: usernameController.text,
      role: 'patient',
    );

    if (response != null && response.user != null) {
      Navigator.of(context).pushReplacementNamed(SignIn.routeName);
    }
  }
}
