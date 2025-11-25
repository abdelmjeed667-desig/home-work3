import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Sample items shown on Home
  List<String> get _sampleItems => [
        'مقال 1: مقدمة',
        'مقال 2: دليل سريع',
        'مقال 3: نصائح',
      ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'مرحباً بك في الصفحة الرئيسية',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 12),

          const SizedBox(height: 20),

          const SizedBox(height: 20),

          Text('مقالات حديثة', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),

          // A small list of sample items
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final item = _sampleItems[index];
              return ListTile(
                leading: const Icon(Icons.article),
                title: Text(item),
                subtitle: const Text('وصف قصير للمقال'),
                onTap: () {},
              );
            },
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemCount: _sampleItems.length,
          ),
        ],
      ),
    );
  }
}
