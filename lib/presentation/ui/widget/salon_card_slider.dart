import 'package:flutter/material.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/presentation/ui/widget/salon_card.dart';

class SalonCardSlider extends StatelessWidget {
  final List<ShopModel> salons;

  const SalonCardSlider({super.key, required this.salons});

  @override
  Widget build(BuildContext context) {
    if (salons.isEmpty) {
      return const SizedBox(
        height: 100,
        child: Center(
          child: Text("No shops available", style: TextStyle(fontSize: 16)),
        ),
      );
    }

    return SizedBox(
      height: 238,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: salons.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => SalonCard(salon: salons[i]),
      ),
    );
  }
}
