import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _darkMode = false;
  double _textScale = 1.0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        const ListTile(
          title: Text('الإعدادات العامة', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        SwitchListTile(
          value: _notifications,
          onChanged: (v) => setState(() => _notifications = v),
          secondary: const Icon(Icons.notifications),
          title: const Text('الإشعارات'),
          subtitle: const Text('تفعيل أو تعطيل الإشعارات من التطبيق'),
        ),
        SwitchListTile(
          value: _darkMode,
          onChanged: (v) => setState(() => _darkMode = v),
          secondary: const Icon(Icons.dark_mode),
          title: const Text('الوضع الداكن'),
          subtitle: const Text('تغيير مظهر التطبيق إلى ظلام/فاتح (محلي)'),
        ),
        ListTile(
          leading: const Icon(Icons.tune),
          title: const Text('حجم النص'),
          subtitle: Slider(
            value: _textScale,
            min: 0.8,
            max: 1.6,
            divisions: 8,
            label: '${( _textScale * 100 ).round()}% ',
            onChanged: (v) => setState(() => _textScale = v),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.info),
          title: const Text('حول التطبيق'),
          subtitle: const Text('إصدار 1.0.0 • تعليمات الاستخدام والمزيد'),
          onTap: () {},
        ),
      ],
    );
  }
}
