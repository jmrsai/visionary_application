import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/providers/user_profile_provider.dart';
import 'package:visionary_app/presentation/screens/onboarding_screen.dart';
import 'package:visionary_app/services/camera_service.dart';
import 'package:visionary_app/services/notification_service.dart';
import 'package:visionary_app/providers/app_state.dart';
import 'package:visionary_app/presentation/screens/main_navigation_screen.dart';
import 'package:visionary_app/core/theme/app_theme.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().initialize();
  
  runApp(const VisionaryApp());
}

class VisionaryApp extends StatelessWidget {
  const VisionaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProfileProvider()),
        ChangeNotifierProvider(create: (_) => CameraService()),
        ChangeNotifierProvider(create: (_) => AppState()),
      ],
      child: Consumer<AppState>(
        builder: (context, appState, child) {
          return MaterialApp(
            title: 'Visionary',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system, // Or ThemeMode.dark, ThemeMode.light
            home: appState.showOnboarding
                ? const OnboardingScreen()
                : const MainNavigationScreen(),
          );
        },
      ),
    );
  }
}
