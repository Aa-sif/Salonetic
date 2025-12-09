import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/state_holder/owner_service_controller.dart';

class ServicesManagementScreen extends StatefulWidget {
  const ServicesManagementScreen({super.key});

  @override
  State<ServicesManagementScreen> createState() => _ServicesManagementScreenState();
}

class _ServicesManagementScreenState extends State<ServicesManagementScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _durationController = TextEditingController();

  late OwnerServiceController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<OwnerServiceController>();
    controller.loadServices();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OwnerServiceController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Services Management"),
            backgroundColor: Colors.pink[100],
          ),
          body: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFDEBFF), Color(0xFFD6B4FE), Color(0xFF40E0D0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: controller.loading
                ? const Center(child: CircularProgressIndicator())
                : controller.services.isEmpty
                ? const Center(child: Text("No services yet"))
                : ListView.builder(
              itemCount: controller.services.length,
              itemBuilder: (_, index) {
                final s = controller.services[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    leading: const Icon(Icons.design_services, color: Colors.pink),
                    title: Text(s.name),
                    subtitle: Text("৳ ${s.cost} • ${s.duration} min"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        final ok = await controller.deleteService(s.id);
                        if (ok) {
                          Get.snackbar("Deleted", s.name);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.pink,
            child: const Icon(Icons.add),
            onPressed: () => _showAddDialog(context),
          ),
        );
      },
    );
  }

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Service"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: _priceController, decoration: const InputDecoration(labelText: "Price (৳)")),
            TextField(controller: _durationController, decoration: const InputDecoration(labelText: "Duration (min)")),
          ],
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              final name = _nameController.text.trim();
              final cost = double.tryParse(_priceController.text.trim()) ?? 0;
              final duration = int.tryParse(_durationController.text.trim()) ?? 0;

              final success = await controller.addService(name, cost, duration);

              if (success) {
                Get.back();
                _nameController.clear();
                _priceController.clear();
                _durationController.clear();
              } else {
                Get.snackbar("Error", controller.errorMessage ?? "Failed to add service");
              }
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }
}
