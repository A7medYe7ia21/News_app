import 'package:flutter/material.dart';
import 'package:tryiak/auth/sign_in.dart';
import 'package:tryiak/auth/sign_up_forpatient.dart';
import 'package:tryiak/auth/sign_up_forpharmacy.dart';

class GetStartScreen extends StatefulWidget {
  static const String routeName = "/getstart";

  @override
  State<GetStartScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartScreen> {
  String? selectedRole;

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(screenSize.width * 0.08),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: screenSize.height * 0.05),

              Column(
                children: [
                  Image.asset(
                    'assets/logo.png',
                    height: screenSize.height * 0.1,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(height: screenSize.height * 0.025),

                  Text(
                    "Get Started",
                    style: TextStyle(
                      fontSize: screenSize.width * 0.09,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF004872),
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenSize.height * 0.06),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildRoleCard(
                    "Patient",
                    "assets/patient.png",
                    "patient",
                    screenSize,
                  ),
                  _buildRoleCard(
                    "Pharmacy",
                    "assets/pharmacy.png",
                    "pharmacy",
                    screenSize,
                  ),
                ],
              ),

              SizedBox(height: screenSize.height * 0.07),

              SizedBox(
                width: double.infinity,
                height: screenSize.height * 0.07,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38B6FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: selectedRole == null
                      ? null
                      : () {
                          if (selectedRole == "patient") {
                            Navigator.pushNamed(
                              context,
                              SignUpForpatient.routeName,
                            );
                          } else if (selectedRole == "pharmacy") {
                            Navigator.pushNamed(
                              context,
                              SignUpForpharmacy.routeName,
                            );
                          }
                        },
                  child: const Text(
                    "CONTINUE",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: screenSize.height * 0.03),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamed(SignIn.routeName);
                    },
                    child: const Text(
                      "Sign in",
                      style: TextStyle(
                        color: Color(0xFF37A950),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF37A950),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    String title,
    String imagePath,
    String role,
    Size screenSize,
  ) {
    final bool isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: Column(
        children: [
          Container(
            width: screenSize.width * 0.35,
            height: screenSize.width * 0.35,
            decoration: BoxDecoration(
              color: isSelected ? Colors.lightBlue[50] : Colors.white,
              border: Border.all(
                color: isSelected ? const Color(0xFF38B6FF) : Colors.grey[300]!,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Image.asset(
                imagePath,
                width: screenSize.width * 0.2,
                height: screenSize.width * 0.2,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: screenSize.height * 0.015),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? const Color(0xFF38B6FF) : Colors.black,
              fontSize: screenSize.width * 0.045,
            ),
          ),
        ],
      ),
    );
  }
}
