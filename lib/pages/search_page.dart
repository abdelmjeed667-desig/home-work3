import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _allItems = [
    'تفاحة',
    'موز',
    'برتقال',
    'موز بالشيكولاتة',
    'مقال تجريبي',
  ];
  List<String> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = List.from(_allItems);
  }

  void _onSearchChanged(String q) {
    final val = q.trim().toLowerCase();
    setState(() {
      if (val.isEmpty) {
        _filtered = List.from(_allItems);
      } else {
        _filtered = _allItems.where((s) => s.toLowerCase().contains(val)).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('ابحث عما تريد', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          TextField(
            key: const Key('search-field'),
            controller: _controller,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'اكتب كلمة البحث هنا...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
            ),
          ),
          const SizedBox(height: 12),
          const Text('نصيحة: يمكنك البحث بالاسم أو الوصف. جرّب كلمات مفتاحية قصيرة للحصول على نتائج أفضل.'),
          const SizedBox(height: 16),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('لا توجد نتائج'))
                : ListView.builder(
                    key: const Key('results-list'),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final item = _filtered[index];
                      return ListTile(
                        leading: const Icon(Icons.article),
                        title: Text(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
