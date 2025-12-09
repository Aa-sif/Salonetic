import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/data/model/category_model.dart';
import 'package:salonetic/presentation/state_holder/category_controller.dart';

class CategorySlider extends StatefulWidget {
  const CategorySlider({super.key});

  @override
  State<CategorySlider> createState() => _CategorySliderState();
}

class _CategorySliderState extends State<CategorySlider> {
  final ScrollController _scrollController = ScrollController();
  int _selected = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      final controller = Get.find<CategoryController>();
      if (controller.categories.isEmpty) return; // No data yet

      int next = (_selected + 1) % controller.categories.length;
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
    _timer?.cancel();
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
            child: GetBuilder<CategoryController>(
              builder: (controller) {
                if (controller.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.error != null) {
                  return Center(
                    child: Text(
                      "Failed to load categories",
                      style: TextStyle(color: Colors.red),
                    ),
                  );
                }

                if (controller.categories.isEmpty) {
                  return const Center(
                    child: Text(
                      "No categories available",
                      style: TextStyle(color: Colors.black54),
                    ),
                  );
                }

                final List<CategoryModel> categories = controller.categories;

                return ListView.separated(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, i) {
                    final cat = categories[i];
                    final selected = i == _selected;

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
                              color: Colors.pinkAccent.withValues(alpha: 0.5),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ] : [],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            cat.icon != null ? Image.network(
                              cat.icon!,
                              width: 36,
                              height: 36,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_not_supported, size: 28),
                            ) : const Icon(Icons.category, size: 30),

                            const SizedBox(height: 4),
                            Text(
                              cat.name,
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}