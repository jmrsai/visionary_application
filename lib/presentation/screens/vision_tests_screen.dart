import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/providers/app_state.dart';
import 'package:visionary_app/core/theme/app_theme.dart';

class VisionTestsScreen extends StatelessWidget {
  const VisionTestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vision Tests'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.read<AppState>().navigateBack(),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Professional Vision Tests',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkCharcoal,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Comprehensive eye health assessments you can do at home',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.mediumGray,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Basic Tests',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkCharcoal,
              ),
            ),
            SizedBox(height: 16),
            // Add test cards here
            Text('Vision tests will be implemented here'),
          ],
        ),
      ),
    );
  }
}