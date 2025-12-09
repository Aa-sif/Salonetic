import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/state_holder/owner_staff_controller.dart';
import 'package:salonetic/data/model/owner_staff_model.dart';

class StaffManagementScreen extends StatelessWidget {
  StaffManagementScreen({super.key});

  final OwnerStaffController controller = Get.put(OwnerStaffController());

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();

  void _showAddDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text("Add Staff Member"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: _roleController, decoration: const InputDecoration(labelText: "Role")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              final ok = await controller.addStaff(
                _nameController.text.trim(),
                _roleController.text.trim(),
              );
              if (ok) {
                _nameController.clear();
                _roleController.clear();
                Get.back();
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Staff Management"),
        backgroundColor: Colors.pink[100],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        backgroundColor: Colors.pink,
        child: const Icon(Icons.add),
      ),
      body: GetBuilder<OwnerStaffController>(
        builder: (c) {
          if (c.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (c.staffList.isEmpty) {
            return const Center(child: Text("No Staff Added Yet"));
          }

          return ListView.builder(
            itemCount: c.staffList.length,
            itemBuilder: (_, i) {
              final OwnerStaffModel s = c.staffList[i];
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.pink[300],
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(s.name),
                  subtitle: Text(s.role),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => controller.deleteStaff(s.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
