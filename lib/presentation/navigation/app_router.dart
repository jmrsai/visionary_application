import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:visionary_app/presentation/screens/home_screen.dart';
import 'package:visionary_app/presentation/screens/eye_test_screen.dart';
import 'package:visionary_app/presentation/screens/rewards_screen.dart';
import 'package:visionary_app/presentation/screens/medication_screen.dart';
import 'package:visionary_app/presentation/screens/ml_screen.dart';
import 'package:visionary_app/presentation/screens/tumbling_e_test_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/eye-test',
        builder: (context, state) => const EyeTestScreen(),
        routes: [
          GoRoute(
            path: 'tumbling-e',
            builder: (context, state) => const TumblingETestScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/rewards',
        builder: (context, state) => const RewardsScreen(),
      ),
      GoRoute(
        path: '/medication',
        builder: (context, state) => const MedicationScreen(),
      ),
      GoRoute(
        path: '/ml',
        builder: (context, state) => const MLScreen(),
      ),
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(
          child: Text('Page not found: ${state.error}'),
        ),
      ),
    ),
  );
}
