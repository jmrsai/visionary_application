import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rewards')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            _buildStreaks(),
            _buildBadges(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Lottie.asset('assets/lottie/trophy.json', height: 150),
          const SizedBox(height: 10),
          Text('Your Progress', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 10),
          const Text('1,250 Points', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStreaks() {
    return Card(
      margin: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStreakItem('Daily Streak', '5 Days', 'assets/lottie/flame.json'),
            _buildStreakItem('Perfect Tests', '3 in a row', 'assets/lottie/star.json'),
          ],
        ),
      ),
    );
  }

  Widget _buildStreakItem(String title, String value, String lottieAsset) {
    return Column(
      children: [
        Lottie.asset(lottieAsset, height: 80),
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
      ],
    );
  }

  Widget _buildBadges(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Badges', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            children: [
              _buildBadge('Visionary Starter', 'assets/images/badge1.png', true),
              _buildBadge('Test Ace', 'assets/images/badge2.png', true),
              _buildBadge('Streak Master', 'assets/images/badge3.png', false),
              _buildBadge('1000 Points', 'assets/images/badge4.png', true),
              _buildBadge('Medication Pro', 'assets/images/badge5.png', false),
              _buildBadge('AI Explorer', 'assets/images/badge6.png', true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String name, String imageAsset, bool unlocked) {
    return Column(
      children: [
        Image.asset(imageAsset, height: 80, color: unlocked ? null : Colors.grey, colorBlendMode: BlendMode.saturation),
        const SizedBox(height: 5),
        Text(name, textAlign: TextAlign.center),
      ],
    );
  }
}
