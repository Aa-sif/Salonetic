import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/controller_binders.dart';
import 'package:salonetic/data/services/wrapper.dart';

class Salonetic extends StatelessWidget {
  const Salonetic({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Salonetic',
      debugShowCheckedModeBanner: false,
      initialBinding: ControllerBinder(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Wrapper(),
    );
  }
}