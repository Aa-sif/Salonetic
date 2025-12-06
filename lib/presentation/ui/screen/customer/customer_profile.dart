import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_in_screen.dart';
import 'package:salonetic/presentation/ui/screen/main_bottom_nav_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool? isLoggedIn;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final logged = await AuthPreferences.isLoggedIn();
    setState(() => isLoggedIn = logged);

    if (!logged) {
      // Redirect to SignIn if not logged in
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAll(() => SignIn(role: AuthRole.customer));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoggedIn == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return _buildProfileUI(context);
  }

  // ---------------------------
  // MAIN PROFILE UI (unchanged)
  // ---------------------------
  Widget _buildProfileUI(BuildContext context) {
    String photoUrl = "https://randomuser.me/api/portraits/men/32.jpg";

    return Scaffold(
      backgroundColor: const Color(0xFFF6EBFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.purple.shade100,
                        backgroundImage: NetworkImage(photoUrl),
                        radius: 34,
                      ),
                      const SizedBox(width: 18),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          SizedBox(height: 2),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Wallet Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF9C6CFF),
                          Color(0xFF6E7AFF),
                          Color(0xFFB9E7FE),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(24),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Wallet balance",
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "\$0.00",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Wallet coming soon!'),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white, width: 1.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            "View wallet",
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Options
                _ProfileOptionCard(
                  options: [
                    _ProfileOption(
                      icon: Icons.person_outline_rounded,
                      label: "Profile",
                      onTap: () {},
                    ),
                    _ProfileOption(
                      icon: Icons.favorite_border,
                      label: "Favourites",
                      onTap: () {},
                    ),
                    _ProfileOption(
                      icon: Icons.assignment_outlined,
                      label: "Forms",
                      onTap: () {},
                    ),
                    _ProfileOption(
                      icon: Icons.shopping_bag_outlined,
                      label: "Product orders",
                      onTap: () {},
                    ),
                    _ProfileOption(
                      icon: Icons.settings_outlined,
                      label: "Settings",
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                _ProfileOptionCard(
                  options: [
                    _ProfileOption(
                      icon: Icons.support_agent_outlined,
                      label: "Support",
                      onTap: () {},
                    ),
                    _ProfileOption(
                      icon: Icons.flag_outlined,
                      label: "English",
                      onTap: () {},
                      trailing: const Text(""),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Logout
                _ProfileOptionCard(
                  options: [
                    _ProfileOption(
                      icon: Icons.logout,
                      label: "Log out",
                      onTap: () {
                        logoutUser();
                      },
                      iconColor: Colors.redAccent,
                      labelColor: Colors.redAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------
  // LOGOUT FUNCTION (cleaned)
  // ---------------------------
  Future<void> logoutUser() async {
    try {
      await FirebaseAuth.instance.signOut();

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      Get.offAll(() => MainBottomNavScreen());
    } catch (e) {
      Get.snackbar("Logout Failed", e.toString());
    }
  }
}

// ------------------------------------------
// Helper Widgets (no changes)
// ------------------------------------------

class _ProfileOptionCard extends StatelessWidget {
  final List<_ProfileOption> options;
  const _ProfileOptionCard({required this.options});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      child: Column(
        children:
        options.map((option) => _ProfileOptionTile(option: option)).toList(),
      ),
    );
  }
}

class _ProfileOptionTile extends StatelessWidget {
  final _ProfileOption option;
  const _ProfileOptionTile({required this.option});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(option.icon, color: option.iconColor ?? Colors.black87),
      title: Text(
        option.label,
        style: TextStyle(
          color: option.labelColor ?? Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: option.trailing ??
          const Icon(Icons.arrow_forward_ios_rounded,
              size: 16, color: Colors.grey),
      onTap: option.onTap,
    );
  }
}

class _ProfileOption {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? labelColor;
  final Widget? trailing;

  _ProfileOption({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.labelColor,
    this.trailing,
  });
}
