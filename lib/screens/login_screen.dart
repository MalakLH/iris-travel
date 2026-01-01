import 'package:flutter/material.dart';
import 'sign_in.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  final Color darkBlue = const Color(0xFF1A2B48);
  final Color lightBlueLink = const Color(0xFF6BA2D4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(233, 240, 248, 1.0),
              Color.fromRGBO(249, 252, 255, 1.0),
              Color.fromRGBO(233, 240, 248, 1.0),
            ],
          ),
        ),
        child: SafeArea( 
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Image.asset('assets/images/logo.png', height: 100),
                ),

                const SizedBox(height: 60),

                _buildLabel("Email"),
                _buildInputField(obscure: false),

                const SizedBox(height: 20),

                _buildLabel("Password"),
                _buildInputField(obscure: true),

                const SizedBox(height: 40),

                OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: darkBlue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    "Log in",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: darkBlue),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    );
                  },
                  child: Text(
                    "I don't have an account",
                    style: TextStyle(color: lightBlueLink),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
      )
    );
  }

  Widget _buildLabel(String text) => Text(
        text,
        style: TextStyle(
            color: darkBlue, fontWeight: FontWeight.w600, fontSize: 16),
      );

  Widget _buildInputField({required bool obscure}) => TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      );
}
