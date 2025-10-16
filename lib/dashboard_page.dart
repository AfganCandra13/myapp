import 'package:flutter/material.dart';
import 'profile_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  final List<String> items = const [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
    'Item 5',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.list),
          title: Text(items[index]),
          onTap: () {
            // Navigasi ke ProfilePage ketika item diklik
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfilePage(name: items[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}
