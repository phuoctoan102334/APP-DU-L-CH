import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/auth_header.dart';
import 'sign_up_step2.dart';
import 'login.dart';

class RegistrationPhase1 extends StatefulWidget {
  const RegistrationPhase1({super.key});

  @override
  State<RegistrationPhase1> createState() => _RegistrationPhase1State();
}

class _RegistrationPhase1State extends State<RegistrationPhase1> {
  String selectedRole = 'Traveler';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SecurityTopBar(),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: ThemePalette.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      _buildRadioButton('Traveler'),
                      const SizedBox(width: 40),
                      _buildRadioButton('Guide'),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      Expanded(child: _buildTextField("First Name", "Tuan")),
                      const SizedBox(width: 20),
                      Expanded(child: _buildTextField("Last Name", "Tran")),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildTextField("Email", "Type email"),
                  const SizedBox(height: 20),
                  _buildTextField("Password", "Type password", obscureText: true),
                  const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                      "Password has more than 6 letters",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildTextField("Confirm Password", "••••••", obscureText: true),
                  const SizedBox(height: 30),
                  const Center(
                    child: Text.rich(
                      TextSpan(
                        text: "By Signing Up, you agree to our ",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                        children: [
                          TextSpan(
                            text: "Terms & Conditions",
                            style: TextStyle(color: ThemePalette.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const RegistrationPhase2()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ThemePalette.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("SIGN UP"),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? "),
                      InkWell(
                        onTap: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const UserLoginView()),
                        ),
                        child: const Text(
                          "Sign In",
                          style: TextStyle(
                            color: ThemePalette.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioButton(String role) {
    bool isSelected = selectedRole == role;
    return InkWell(
      onTap: () => setState(() => selectedRole = role),
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: isSelected ? ThemePalette.primary : Colors.grey,
          ),
          const SizedBox(width: 8),
          Text(
            role,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? ThemePalette.textPrimary : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String hint, {bool obscureText = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: ThemePalette.textPrimary, fontWeight: FontWeight.bold)),
        TextField(
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey)),
            focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: ThemePalette.primary)),
          ),
        ),
      ],
    );
  }
}
