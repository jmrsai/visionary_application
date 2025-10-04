import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/providers/user_profile_provider.dart';
import 'package:visionary_app/onboarding_screen.dart';
import 'package:visionary_app/services/camera_service.dart';
import 'package:visionary_app/services/notification_service.dart';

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
      ],
      child: MaterialApp(
        title: 'Visionary',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: OnboardingScreen(),
      ),
    );
  }
}
