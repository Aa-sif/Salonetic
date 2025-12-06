import 'dart:async';
import 'package:flutter/material.dart';

class CategorySlider extends StatefulWidget {
  const CategorySlider({super.key});

  @override
  State<CategorySlider> createState() => _CategorySliderState();
}

class _CategorySliderState extends State<CategorySlider> {
  final ScrollController _scrollController = ScrollController();
  int _selected = 0;
  late Timer _timer;

  final List<Map<String, dynamic>> _categories = [
    {
      "label": "Hair",
      "icon": Icons.blender,
      "image": "https://img.icons8.com/ios/64/hair-dryer.png",
    },
    {
      "label": "Spa",
      "icon": Icons.spa,
      "image": "https://img.icons8.com/ios/64/spa.png",
    },
    {
      "label": "Nails",
      "icon": Icons.brush,
      "image": "https://img.icons8.com/ios/64/nail-polish.png",
    },
    {
      "label": "Barber",
      "icon": Icons.chair_alt,
      "image": "https://img.icons8.com/ios/64/barber-chair.png",
    },
    {
      "label": "Massage",
      "icon": Icons.self_improvement,
      "image": "https://img.icons8.com/ios/64/massage.png",
    },
    {
      "label": "Skin",
      "icon": Icons.face,
      "image": "https://img.icons8.com/ios/64/facial-treatment.png",
    },
    {
      "label": "Brows",
      "icon": Icons.remove_red_eye,
      "image": "https://img.icons8.com/ios/64/eyebrow.png",
    },
    {
      "label": "Makeup",
      "icon": Icons.brush_outlined,
      "image": "https://img.icons8.com/ios/64/lipstick.png",
    },
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      int next = (_selected + 1) % _categories.length;
      _scrollController.animateTo(
        next * 116.0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      setState(() => _selected = next);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Text(
              "Categories",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
            ),
          ),
          Expanded(
            child: ListView.separated(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                bool selected = i == _selected;
                final cat = _categories[i];
                return GestureDetector(
                  onTap: () => setState(() => _selected = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    width: 105,
                    decoration: BoxDecoration(
                      color: selected ? Colors.pink[50] : Colors.white,
                      border: Border.all(
                        color: selected ? Colors.pink : Colors.pink.shade100,
                        width: selected ? 2.1 : 1.0,
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: selected
                          ? [
                        BoxShadow(
                          color: Colors.pinkAccent.withOpacity(0.11),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                          : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.network(
                          cat['image'],
                          width: 36,
                          height: 36,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(
                            Icons.image_not_supported,
                            size: 28,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          cat['label'],
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: selected ? Colors.pink : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}