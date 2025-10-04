import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EyeTestScreen extends StatelessWidget {
  const EyeTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Eye Tests')),
      body: ListView(
        children: [
          _buildTestItem(context, 'Tumbling E Test', 'A classic visual acuity test.', '/tumbling-e'),
          // Add more tests here as they are created
        ],
      ),
    );
  }

  Widget _buildTestItem(BuildContext context, String title, String subtitle, String route) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => context.go(route),
    );
  }
}
