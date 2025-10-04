import 'package:go_router/go_router.dart';
import 'package:visionary/presentation/screens/home_screen.dart';
import 'package:visionary/presentation/screens/eye_test_screen.dart';
import 'package:visionary/presentation/screens/rewards_screen.dart';
import 'package:visionary/presentation/screens/medication_screen.dart';
import 'package:visionary/presentation/screens/ml_screen.dart';
import 'package:visionary/presentation/screens/tumbling_e_test_screen.dart';

class AppRouter {
  GoRouter config() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/eye-test',
          builder: (context, state) => const EyeTestScreen(),
        ),
        GoRoute(
            path: '/tumbling-e',
            builder: (context, state) => const TumblingETestScreen()),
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
    );
  }
}
