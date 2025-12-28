import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:visionary_app/providers/user_profile_provider.dart';
import '../widgets/home_carousel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfile = Provider.of<UserProfileProvider>(context).userProfile;

    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${userProfile?.name ?? 'User'}!'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () { 
              // TODO: Implement settings screen navigation
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const HomeCarousel(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _buildMenuCard(context, 'Symptom Checker', Icons.local_hospital, '/symptom-checker'),
                  // _buildMenuCard(context, 'Eye Tests', Icons.visibility, '/eye-test'),
                  // _buildMenuCard(context, 'Rewards', Icons.emoji_events, '/rewards'),
                  // _buildMenuCard(context, 'Medication', Icons.medical_services, '/medication'),
                  // _buildMenuCard(context, 'AI Doctor', Icons.remove_red_eye, '/ml'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, String route) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () => context.go(route),
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 10),
            Text(title, style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center,),
          ],
        ),
      ),
    );
  }
}
