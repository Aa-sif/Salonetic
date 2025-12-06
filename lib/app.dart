import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/home_screen.dart';

class Salonetic extends StatelessWidget {
  const Salonetic({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Salonetic',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}