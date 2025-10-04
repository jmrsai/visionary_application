import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:visionary/presentation/blocs/user/user_bloc.dart';
import '../widgets/home_carousel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            if (state is UserLoaded) {
              return Text('Welcome, ${state.userData['name']}!');
            } else {
              return const Text('Visionary');
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const HomeCarousel(),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              children: [
                _buildMenuCard(context, 'Eye Tests', Icons.visibility, '/eye-test'),
                _buildMenuCard(context, 'Rewards', Icons.emoji_events, '/rewards'),
                _buildMenuCard(context, 'Medication', Icons.medical_services, '/medication'),
                _buildMenuCard(context, 'AI Doctor', Icons.remove_red_eye, '/ml'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, String route) {
    return Card(
      child: InkWell(
        onTap: () => context.go(route),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50),
            const SizedBox(height: 10),
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
          ],
        ),
      ),
    );
  }
}
