import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_up_screen.dart';
import 'package:salonetic/presentation/ui/screen/auth/verify_email.dart';
import 'package:salonetic/presentation/ui/screen/main_bottom_nav_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/create_shop_screen.dart';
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

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text.trim(),
      );

      final user = cred.user;
      if (user == null) {
        Get.snackbar("Error", "Login failed");
        return;
      }
      final idToken = await user.getIdToken();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", idToken!);

      final check = await Get.find<NetworkCaller>().getRequest(
        url: Urls.authMe,
        token: idToken,
      );
      bool registered = check.isSuccess && check.responseData["registered"] == true;
      if (!registered) {
        final reg = await Get.find<NetworkCaller>().postRequest(
          url: Urls.registerUser,
          token: idToken,
          body: {
            "role": widget.role.name,
            "name": user.email ?? "",
            "phone": "",
          },
        );

        if (!reg.isSuccess) {
          Get.snackbar("Error", reg.errorMassage ?? "Registration failed");
          return;
        }
      }

      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("role", widget.role.name);
      await prefs.setString("email", user.email ?? "");
      await prefs.setString("uid", user.uid);

      if (!user.emailVerified) {
        Get.off(() => VerifyEmail(role: widget.role,));
        return;
      }

      if (widget.role == AuthRole.owner) {
        final shopCheck = await Get.find<NetworkCaller>().getRequest(
          url: Urls.ownerMyShop,
          token: idToken,
        );
        if (shopCheck.isSuccess) {
          bool exists = shopCheck.responseData["exists"] ?? false;
          if (exists) {
            Get.offAll(() => const ShopHomeScreen());
          } else {
            Get.offAll(() => CreateShopScreen());
          }
        } else {
          Get.snackbar("Error", shopCheck.errorMassage ?? "Shop check failed");
        }
      }
      else {
        Get.offAll(() => const MainBottomNavScreen());
      }

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Failed", e.message ?? e.code);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    if (mounted) setState(() => _isLoading = false);
  }

  void _navigateToRegister() {
    Get.to(() => SignUp(role: widget.role,));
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
