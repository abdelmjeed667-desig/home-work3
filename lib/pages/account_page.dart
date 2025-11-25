import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 48),
          ),
          const SizedBox(height: 12),
          const Text('اسم المستخدم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('user@example.com', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // Example: show edit dialog
              showDialog(
                context: context,
                builder: (ctx) {
                  final nameController = TextEditingController(text: 'اسم المستخدم');
                  final emailController = TextEditingController(text: 'user@example.com');
                  return AlertDialog(
                    title: const Text('تعديل الملف الشخصي'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(controller: nameController, decoration: const InputDecoration(labelText: 'الاسم')),
                        TextField(controller: emailController, decoration: const InputDecoration(labelText: 'البريد الإلكتروني')),
                      ],
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('إلغاء')),
                      ElevatedButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('حفظ')),
                    ],
                  );
                },
              );
            },
            icon: const Icon(Icons.edit),
            label: const Text('تعديل الملف الشخصي'),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('تسجيل الخروج'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
