import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_up_screen.dart';
import 'package:salonetic/presentation/ui/screen/auth/verify_email.dart';
import 'package:salonetic/presentation/ui/screen/main_bottom_nav_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/shop_home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignIn extends StatefulWidget {
  final AuthRole role;
  const SignIn({super.key, required this.role});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  bool _showPassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
  //
  // Future<void> _handleLogin() async {
  //   if (!_formKey.currentState!.validate()) return;
  //
  //   setState(() => _isLoading = true);
  //
  //   try {
  //     // 1. Firebase Login
  //     final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
  //       email: _emailTEController.text.trim(),
  //       password: _passwordTEController.text.trim(),
  //     );
  //
  //     final user = cred.user;
  //     if (user == null) {
  //       Get.snackbar("Error", "Login failed");
  //       return;
  //     }
  //
  //     // 2. Save role/email in Firestore
  //     await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
  //       "email": user.email,
  //       "role": widget.role.name,
  //       "updatedAt": FieldValue.serverTimestamp(),
  //     }, SetOptions(merge: true));
  //
  //     // 3. Save login session locally
  //     final prefs = await SharedPreferences.getInstance();
  //     await prefs.setBool('isLoggedIn', true);
  //     await prefs.setString('role', widget.role.name);
  //     await prefs.setString('email', user.email!);
  //     await prefs.setString('uid', user.uid);
  //
  //     // 4. Email Verification Check
  //     if (!user.emailVerified) {
  //       Get.off(() => const VerifyEmail());
  //       return;
  //     }
  //
  //     // 5. Success — return to AuthGuard
  //     Get.back(result: true);
  //
  //   } on FirebaseAuthException catch (e) {
  //     Get.snackbar("Login Failed", e.message ?? e.code);
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   }
  //
  //   if (mounted) setState(() => _isLoading = false);
  // }
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // Firebase Login
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text.trim(),
      );

      final user = cred.user;
      if (user == null) {
        Get.snackbar("Error", "Login failed");
        return;
      }

      // Save Firestore role info
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        "email": user.email,
        "role": widget.role.name,
        "updatedAt": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // Save session locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('role', widget.role.name);
      await prefs.setString('email', user.email!);
      await prefs.setString('uid', user.uid);

      // Email verification
      if (!user.emailVerified) {
        Get.off(() => const VerifyEmail());
        return;
      }

      // ----------------------------------------
      // ROLE-BASED NAVIGATION
      // ----------------------------------------
      if (widget.role == AuthRole.owner) {
        // OWNER → Dashboard
        Get.offAll(() => const ShopHomeScreen());
      } else {
        // CUSTOMER → Go to Profile tab (or refresh main nav)
        Get.offAll(() => const MainBottomNavScreen());
        // Get.close(1);
      }

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Failed", e.message ?? e.code);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    if (mounted) setState(() => _isLoading = false);
  }


  void _navigateToRegister() {
    Get.to(() => const SignUp());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9CFFC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 120),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildEmailField(),
                const SizedBox(height: 18),
                _buildPasswordField(),
                const SizedBox(height: 6),
                _buildPasswordHint(),
                const SizedBox(height: 24),
                _buildLoginButton(),
                const SizedBox(height: 20),
                _buildRegisterText(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------------
  // UI BUILDERS (original design)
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
      obscureText: _showPassword,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: "Password",
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _showPassword = !_showPassword),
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

  Widget _buildPasswordHint() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "Password must be at least 8 chars, include uppercase, number & special char",
        style: TextStyle(color: Colors.grey[700], fontSize: 11.5),
      ),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: _isLoading ? const Center(child: CircularProgressIndicator()) : ElevatedButton(
        onPressed: _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text("Login", style: TextStyle(fontSize: 17)),
      ),
    );
  }

  Widget _buildRegisterText() {
    return GestureDetector(
      onTap: _navigateToRegister,
      child: const Text(
        "Register",
        style: TextStyle(
          color: Colors.white,
          decoration: TextDecoration.underline,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
