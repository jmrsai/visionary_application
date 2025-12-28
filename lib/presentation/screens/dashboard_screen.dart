import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/providers/app_state.dart';
import 'package:visionary_app/core/theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(appState.userName),
                  const SizedBox(height: 24),
                  _buildDailyPlan(),
                  const SizedBox(height: 24),
                  _buildQuickActions(context),
                  const SizedBox(height: 24),
                  _buildAdvancedFeatures(context),
                  const SizedBox(height: 24),
                  _buildHealthTip(),
                  const SizedBox(height: 100), // Bottom navigation space
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(String userName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning, $userName! 👋',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkCharcoal,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'How are your eyes feeling today?',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.mediumGray,
          ),
        ),
      ],
    );
  }

  Widget _buildDailyPlan() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.lightBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.today, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'Your Daily Plan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildPlanItem('Complete 5-min Eye Exercise', false),
          _buildPlanItem('Take Vision Acuity Test', false),
          _buildPlanItem('AI Health Check-in', true),
        ],
      ),
    );
  }

  Widget _buildPlanItem(String title, bool completed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: completed ? AppTheme.secondaryGreen : Colors.transparent,
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: completed
                ? const Icon(Icons.check, color: Colors.white, size: 12)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                decoration: completed ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {
        'icon': Icons.smart_toy,
        'title': 'AI Health Chat',
        'subtitle': 'Comprehensive assistant',
        'gradient': const LinearGradient(colors: [Colors.blue, Colors.purple]),
        'featured': true,
        'view': ViewType.aiChatbot,
      },
      {
        'icon': Icons.visibility,
        'title': 'Vision Tests',
        'subtitle': 'Check your eyesight',
        'color': Colors.green,
        'view': ViewType.visionTests,
      },
      {
        'icon': Icons.fitness_center,
        'title': 'Exercises',
        'subtitle': 'Reduce eye strain',
        'color': Colors.purple,
        'view': ViewType.exercises,
      },
      {
        'icon': Icons.sports_esports,
        'title': 'Sports Vision',
        'subtitle': 'Athletic training',
        'color': Colors.orange,
        'view': ViewType.sportsVision,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkCharcoal,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return _buildActionCard(context, action);
          },
        ),
      ],
    );
  }

  Widget _buildActionCard(BuildContext context, Map<String, dynamic> action) {
    final isFeatured = action['featured'] == true;
    
    return GestureDetector(
      onTap: () {
        context.read<AppState>().setCurrentView(action['view'] as ViewType);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: isFeatured ? Border.all(color: Colors.blue.withOpacity(0.3), width: 2) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: action['gradient'],
                color: action['color'],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                action['icon'] as IconData,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    action['title'] as String,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkCharcoal,
                    ),
                  ),
                ),
                if (isFeatured)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'New!',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              action['subtitle'] as String,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.mediumGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedFeatures(BuildContext context) {
    final features = [
      {
        'icon': Icons.psychology,
        'title': 'Quick Symptom Check',
        'subtitle': 'Fast symptom analysis',
        'view': ViewType.symptomChecker,
      },
      {
        'icon': Icons.scanner,
        'title': 'Squint Assessment',
        'subtitle': 'Eye alignment check',
        'view': ViewType.squintAssessment,
      },
      {
        'icon': Icons.medical_services,
        'title': 'Disease Detection',
        'subtitle': 'AI image analysis',
        'view': ViewType.diseaseDetection,
      },
      {
        'icon': Icons.games,
        'title': 'Kids Zone',
        'subtitle': 'Fun vision games',
        'view': ViewType.kidsZone,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Advanced Features',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkCharcoal,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: features.length,
          itemBuilder: (context, index) {
            final feature = features[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                onTap: () {
                  context.read<AppState>().setCurrentView(feature['view'] as ViewType);
                },
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.lightGray,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    feature['icon'] as IconData,
                    color: AppTheme.primaryBlue,
                  ),
                ),
                title: Text(
                  feature['title'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(feature['subtitle'] as String),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildHealthTip() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.secondaryGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.secondaryGreen.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.lightbulb,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Did You Know?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkCharcoal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Following the 20-20-20 rule can reduce digital eye strain by up to 60%. Every 20 minutes, look at something 20 feet away for 20 seconds.',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.darkCharcoal,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}