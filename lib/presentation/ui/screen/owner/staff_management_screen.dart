import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_in_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StaffManagementScreen extends StatefulWidget {
  const StaffManagementScreen({Key? key}) : super(key: key);

  @override
  State<StaffManagementScreen> createState() => _StaffManagementScreenState();
}

class _StaffManagementScreenState extends State<StaffManagementScreen> {
  final List<Map<String, String>> staff = [
    {
      'name': 'Sarah Ahmed',
      'role': 'Hair Stylist',
      'avatar': 'https://randomuser.me/api/portraits/women/65.jpg',
    },
    {
      'name': 'Lina Begum',
      'role': 'Beautician',
      'avatar': 'https://randomuser.me/api/portraits/women/44.jpg',
    },
  ];

  final _nameController = TextEditingController();
  final _roleController = TextEditingController();

  void _addStaff() {
    if (_nameController.text.isNotEmpty && _roleController.text.isNotEmpty) {
      setState(() {
        staff.add({
          'name': _nameController.text,
          'role': _roleController.text,
          'avatar': '',
        });
        _nameController.clear();
        _roleController.clear();
      });
      Navigator.pop(context);
    }
  }

  void _showAddStaffDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Staff Member'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: _roleController,
              decoration: const InputDecoration(labelText: 'Role'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(onPressed: _addStaff, child: const Text('Add')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[100],
        elevation: 1,
        title: const Text(
          'Staff Management',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDEBFF), Color(0xFFD6B4FE), Color(0xFF40E0D0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: staff.isEmpty
                  ? const Center(
                child: Text(
                  'No staff added yet!',
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              )
                  : ListView.builder(
                itemCount: staff.length,
                itemBuilder: (context, index) {
                  final member = staff[index];
                  return Card(
                    color: Colors.white.withOpacity(0.95),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ListTile(
                      leading: member['avatar']!.isNotEmpty
                          ? CircleAvatar(
                        backgroundImage: NetworkImage(
                          member['avatar']!,
                        ),
                        radius: 24,
                      )
                          : CircleAvatar(
                        backgroundColor: Colors.pink[200],
                        radius: 24,
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(member['name']!),
                      subtitle: Text(member['role']!),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            staff.removeAt(index);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _showAddStaffDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[600],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Add Staff',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
