import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/providers/app_state.dart';
import 'package:visionary_app/presentation/screens/dashboard_screen.dart';
import 'package:visionary_app/presentation/screens/ai_health_chatbot_screen.dart';
import 'package:visionary_app/presentation/screens/vision_tests_screen.dart';
import 'package:visionary_app/presentation/screens/exercises_screen.dart';
import 'package:visionary_app/presentation/screens/profile_screen.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return Scaffold(
          body: _getScreen(appState.currentView),
          bottomNavigationBar: _buildBottomNavigation(context, appState),
        );
      },
    );
  }

  Widget _getScreen(visionary_app.ViewType currentView) {
    switch (currentView) {
      case visionary_app.ViewType.dashboard:
        return const DashboardScreen();
      case visionary_app.ViewType.aiChatbot:
        return const AIHealthChatbotScreen();
      case visionary_app.ViewType.visionTests:
        return const VisionTestsScreen();
      case visionary_app.ViewType.exercises:
        return const ExercisesScreen();
      case visionary_app.ViewType.profile:
        return const ProfileScreen();
      default:
        return const DashboardScreen();
    }
  }

  Widget _buildBottomNavigation(BuildContext context, AppState appState) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _getNavigationIndex(appState.currentView),
      onTap: (index) => _onNavigationTap(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.smart_toy),
          label: 'AI Chat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.visibility),
          label: 'Tests',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.fitness_center),
          label: 'Exercises',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  int _getNavigationIndex(visionary_app.ViewType currentView) {
    switch (currentView) {
      case visionary_app.ViewType.dashboard:
        return 0;
      case visionary_app.ViewType.aiChatbot:
        return 1;
      case visionary_app.ViewType.visionTests:
        return 2;
      case visionary_app.ViewType.exercises:
        return 3;
      case visionary_app.ViewType.profile:
        return 4;
      default:
        return 0;
    }
  }

  void _onNavigationTap(BuildContext context, int index) {
    final appState = context.read<AppState>();
    
    switch (index) {
      case 0:
        appState.setCurrentView(visionary_app.ViewType.dashboard);
        break;
      case 1:
        appState.setCurrentView(visionary_app.ViewType.aiChatbot);
        break;
      case 2:
        appState.setCurrentView(visionary_app.ViewType.visionTests);
        break;
      case 3:
        appState.setCurrentView(visionary_app.ViewType.exercises);
        break;
      case 4:
        appState.setCurrentView(visionary_app.ViewType.profile);
        break;
    }
  }
}
