import 'package:flutter/material.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_in_screen.dart';
import 'package:salonetic/presentation/ui/screen/customer/booking_screen.dart';
import 'package:salonetic/presentation/ui/screen/customer/customer_home_screen.dart';
import 'package:salonetic/presentation/ui/screen/customer/customer_profile.dart';
// import 'package:salonetic/presentation/ui/screen/customer/customer_profile.dart';
import 'package:salonetic/presentation/ui/screen/customer/search_screen.dart';
import 'package:salonetic/presentation/ui/utils/app_colors.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {
  int _selectedIndex=0;
  final List<Widget> _screen = [
    CustomerHomeScreen(),
    SearchScreen(),
    BookingsScreen(),
    // SignIn(role: AuthRole.customer,),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index){
          _selectedIndex=index;
          if (mounted) {
            setState(() {});
          }
        },
        selectedItemColor:AppColors.themeColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search),label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.book),label: 'Booking'),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile'),
        ],
      ),
    );
  }

}
