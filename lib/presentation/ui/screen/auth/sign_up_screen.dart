import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/verify_email.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUp> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _confirmPasswordTEController = TextEditingController();

  bool _showPassword1 = true;
  bool _showPassword2 = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    _confirmPasswordTEController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    if (_passwordTEController.text.trim() !=
        _confirmPasswordTEController.text.trim()) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Create Firebase User
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text.trim(),
      );

      final user = cred.user;
      if (user == null) {
        Get.snackbar("Error", "Sign Up failed");
        return;
      }

      // 2. Create Firestore record (Signup always customer)
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .set({
        "email": user.email,
        "role": AuthRole.customer.name,
        "createdAt": FieldValue.serverTimestamp(),
      });

      // 3. Send verification email
      await user.sendEmailVerification();

      // 4. Go to VerifyEmail screen
      Get.off(() => const VerifyEmail());

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Sign Up Failed", e.message ?? e.code);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    if (mounted) setState(() => _isLoading = false);
  }

  void _navigateToSignIn() {
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9CFFC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 60),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 30),
                _buildEmailField(),
                const SizedBox(height: 18),
                _buildPasswordField(),
                const SizedBox(height: 18),
                _buildConfirmPasswordField(),
                const SizedBox(height: 24),
                _buildSignUpButton(),
                const SizedBox(height: 20),
                _buildBottomText(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------------
  // UI (original design preserved)
  // ----------------------------

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailTEController,
      keyboardType: TextInputType.emailAddress,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: "Email",
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Enter your email";
        }
        if (!GetUtils.isEmail(value.trim())) {
          return "Enter a valid email";
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordTEController,
      obscureText: _showPassword1,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: "Password",
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(_showPassword1 ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _showPassword1 = !_showPassword1),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Enter your password";
        }
        return null;
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordTEController,
      obscureText: _showPassword2,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: "Confirm Password",
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(_showPassword2 ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _showPassword2 = !_showPassword2),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Enter your password again";
        }
        if (value != _passwordTEController.text) {
          return "Passwords do not match";
        }
        return null;
      },
    );
  }

  Widget _buildSignUpButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ElevatedButton(
        onPressed: _handleSignUp,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text("Sign Up", style: TextStyle(fontSize: 17)),
      ),
    );
  }

  Widget _buildBottomText() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black),
        children: [
          const TextSpan(text: "Already have an account? "),
          TextSpan(
            text: "Sign In",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
            recognizer: TapGestureRecognizer()..onTap = _navigateToSignIn,
          ),
        ],
      ),
    );
  }
}
