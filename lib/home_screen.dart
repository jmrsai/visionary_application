import 'package:flutter/material.dart';
import 'package:visionary_app/models/user_profile.dart';
import 'package:visionary_app/modules/digital_eye_strain_zone/blink_rate_monitor.dart';
import 'package:visionary_app/modules/universal_vision_screening/ishihara_test.dart';
import 'package:visionary_app/modules/universal_vision_screening/lea_symbols_test.dart';
import 'package:visionary_app/ai_features/ai_symptom_checker.dart';

class HomeScreen extends StatelessWidget {
  final UserProfile profile;

  const HomeScreen({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${profile.name}!'),
        backgroundColor: Colors.teal.shade700,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDashboardCard(
              context: context,
              title: 'Universal Vision Screening',
              icon: Icons.visibility,
              color: Colors.blue,
              children: [
                _buildFeatureButton(
                  context: context,
                  title: 'LEA Symbols Test',
                  subtitle: 'Test your visual acuity.',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LeaSymbolsTestScreen(profile: profile),
                    ),
                  ),
                ),
                _buildFeatureButton(
                  context: context,
                  title: 'Ishihara Color Test',
                  subtitle: 'Check for color blindness.',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => IshiharaTestScreen(),
                    ),
                  ),
                ),
              ],
            ),
            _buildDashboardCard(
              context: context,
              title: 'Digital Eye Strain Zone',
              icon: Icons.phone_android,
              color: Colors.purple,
              children: [
                _buildFeatureButton(
                  context: context,
                  title: 'Blink Rate Monitor',
                  subtitle: 'Are you blinking enough?',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BlinkRateMonitorScreen(),
                    ),
                  ),
                ),
              ],
            ),
            _buildDashboardCard(
              context: context,
              title: 'AI Vision Companion',
              icon: Icons.lightbulb_outline,
              color: Colors.green,
              children: [
                _buildFeatureButton(
                  context: context,
                  title: 'AI Symptom Checker',
                  subtitle: 'Get instant analysis.',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AISymptomCheckerScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 32, color: color),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureButton({
    required BuildContext context,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
