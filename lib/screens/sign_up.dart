import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // <-- AJOUTÉ

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const _background = Color(0xFFF5F9FF);
  static const _lightBlue = Color(0xFF74A4C3);

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    // 1. Validation de base
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // 2. Création de l'utilisateur dans Firebase Auth
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      final User? user = userCredential.user;

      if (user != null) {
        // 3. Mise à jour du profil Auth (DisplayName)
        await user.updateDisplayName(_nameController.text.trim());

        // 4. CRÉATION DU DOCUMENT DANS FIRESTORE <-- NOUVEAU
        // On utilise l'UID de l'utilisateur comme ID du document
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'displayName': _nameController.text.trim(),
          'email': _emailController.text.trim(),
          'photoUrl':
              'https://ui-avatars.com/api/?name=${_nameController.text.trim()}&background=random',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 5. Navigation vers l'écran suivant
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/cities');
      }
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is not valid.';
      } else {
        message = e.message ?? 'An error occurred. Please try again.';
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('An error occurred saving your profile.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // --- LE RESTE DE TON CODE (Build, UI, etc.) RESTE IDENTIQUE ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24.0),
              _buildLogoSection(),
              const SizedBox(height: 40.0),
              _buildLabeledField(
                  label: 'Full name', controller: _nameController),
              const SizedBox(height: 16.0),
              _buildLabeledField(
                  label: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 16.0),
              _buildLabeledField(
                  label: 'Password',
                  controller: _passwordController,
                  obscureText: true),
              const SizedBox(height: 32.0),
              _PrimaryButton(
                label: 'Sign up',
                textColor: Colors.black,
                borderColor: Colors.black,
                onPressed: _isLoading ? null : () => _signUp(),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.black),
                      )
                    : null,
              ),
              const SizedBox(height: 24.0),
              const Center(
                child: Text(
                  'OR',
                  style: TextStyle(
                    color: _lightBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              _PrimaryButton(
                label: 'Login with Google',
                leading: const Icon(Icons.g_mobiledata,
                    size: 24.0, color: Colors.redAccent),
                borderColor: Colors.grey.shade400,
                onPressed: () {
                  // TODO: Implement Google Sign In
                },
              ),
              const SizedBox(height: 12.0),
              _PrimaryButton(
                label: 'Login with Facebook',
                leading: const Icon(Icons.facebook,
                    size: 22.0, color: Color(0xFF1778F2)),
                borderColor: Colors.grey.shade400,
                onPressed: () {
                  // TODO: Implement Facebook Sign In
                },
              ),
              const SizedBox(height: 24.0),
              Center(
                child: TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/login'),
                  child: const Text("Already have an account? Login",
                      style: TextStyle(color: _lightBlue)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Utilisation d'un placeholder si l'image n'est pas encore là
        const Icon(Icons.travel_explore, size: 80, color: _lightBlue),
        const SizedBox(height: 8.0),
      ],
    );
  }

  Widget _buildLabeledField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 14.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8.0),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: '.................',
            hintStyle: TextStyle(color: Colors.grey.shade500),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.0),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.0),
              borderSide: const BorderSide(color: Colors.black87, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    this.onPressed,
    this.textColor,
    this.borderColor,
    this.leading,
    this.child,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? textColor;
  final Color? borderColor;
  final Widget? leading;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.0,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide(
              color: borderColor ?? Colors.grey.shade400, width: 1.2),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
        ),
        onPressed: onPressed,
        child: child ??
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: 8.0),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: textColor ?? Colors.black,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
      ),
    );
  }
}
