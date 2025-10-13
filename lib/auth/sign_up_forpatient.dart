import 'package:flutter/material.dart';
import 'package:tryiak/app_theme.dart';
import 'package:tryiak/auth/sign_in.dart';

class SignUpForpatient extends StatefulWidget {
  static const String routeName = "/signUpPatient";

  @override
  State<SignUpForpatient> createState() => _SignUpForPatientState();
}

class _SignUpForPatientState extends State<SignUpForpatient> {
  bool acceptTerms = false;
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return GestureDetector(
      // انا لفيت الشاشه كلها بزرار دا عشان لما اجي اضغط برا يشيل الفوكس
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Sign up",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.gray,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  buildLabel("Username"),
                  TextField(
                    decoration: const InputDecoration(
                      hintText: "Your username",
                    ),
                  ),
                  const SizedBox(height: 20),

                  buildLabel("Email"),
                  TextField(
                    decoration: const InputDecoration(hintText: "Your email"),
                  ),
                  const SizedBox(height: 20),

                  buildLabel("Password"),
                  TextField(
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
                          style: TextStyle(color: AppTheme.gray, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: screenSize.height * 0.06,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text("Sign up"),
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
                          Navigator.of(context).pushNamed(SignIn.routeName);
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
}
