import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/providers/app_state.dart';
import 'package:visionary_app/core/theme/app_theme.dart';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eye Exercises'),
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
              'Guided Eye Exercises',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkCharcoal,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Reduce strain and improve eye muscle function',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.mediumGray,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Strain Relief',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkCharcoal,
              ),
            ),
            SizedBox(height: 16),
            // Add exercise cards here
            Text('Eye exercises will be implemented here'),
          ],
        ),
      ),
    );
  }
}


class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eye Exercises'),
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
              'Guided Eye Exercises',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkCharcoal,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Reduce strain and improve eye muscle function',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.mediumGray,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Strain Relief',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkCharcoal,
              ),
            ),
            SizedBox(height: 16),
            // Add exercise cards here
            Text('Eye exercises will be implemented here'),
          ],
        ),
      ),
    );
  }
}
