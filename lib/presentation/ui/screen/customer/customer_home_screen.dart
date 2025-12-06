import 'package:flutter/material.dart';
import 'package:salonetic/presentation/ui/widget/salon_card_slider.dart';
import 'package:salonetic/presentation/ui/screen/customer/search_screen.dart';
import 'package:salonetic/presentation/ui/widget/categorie_slider.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showHello = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels > 18 && _showHello) {
        setState(() {
          _showHello = false;
        });
      } else if (_scrollController.position.pixels <= 18 && !_showHello) {
        setState(() {
          _showHello = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6EBFF),
      child: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                height: _showHello ? 52 : 0,
                curve: Curves.easeInOut,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, top: 18, bottom: 0),
                  child: _showHello ? Text(
                    'Salonetic',
                    style: TextStyle(
                      fontFamily: 'PlayfairDisplay',
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                      color: Colors.black87,
                      letterSpacing: 1.2,
                    ),
                  )
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              const CategorySlider(),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                child: Text(
                  "Recently viewed",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
              SalonCardSlider(salons: demoSalons.take(4).toList()),
              const SizedBox(height: 12),
              // --- Recommended ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 3,
                ),
                child: Text(
                  "Recommended",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
              SalonCardSlider(salons: demoSalons.reversed.take(4).toList()),
              const SizedBox(height: 12),
              // --- New to Salonetic ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 3,
                ),
                child: Text(
                  "New to Salonetic",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
              SalonCardSlider(salons: demoSalons.skip(2).take(4).toList()),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}