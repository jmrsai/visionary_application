import 'package:shared_preferences/shared_preferences.dart';
import 'package:visionary_app/domain/entities/reward_entity.dart';
import 'package:visionary_app/domain/entities/streak_entity.dart';

class RewardsService {
  static const String _xpKey = 'user_xp';
  static const String _streakKey = 'streak_data';

  Future<void> addXP(int points, {bool isDaily = false}) async {
    final prefs = await SharedPreferences.getInstance();
    int currentXP = prefs.getInt(_xpKey) ?? 0;
    currentXP += points;
    await prefs.setInt(_xpKey, currentXP);

    if (isDaily) {
      await _updateStreak();
    }

    await _checkUnlocks(currentXP);
  }

  Future<void> _updateStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final lastDateString = prefs.getString('last_activity');
    final lastDate = lastDateString != null ? DateTime.parse(lastDateString) : DateTime(1970);

    if (today.difference(lastDate).inDays == 1) {
      int streak = prefs.getInt('current_streak') ?? 0;
      streak++;
      await prefs.setInt('current_streak', streak);
    } else if (today.difference(lastDate).inDays > 1) {
      await prefs.setInt('current_streak', 1);
    }
    await prefs.setString('last_activity', today.toIso8601String());
  }

  Future<StreakEntity> getStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final lastActivityString = prefs.getString('last_activity');
    final lastActivity = lastActivityString != null ? DateTime.parse(lastActivityString) : DateTime.now();

    return StreakEntity(
      currentStreak: prefs.getInt('current_streak') ?? 0,
      lastActivity: lastActivity,
      totalStreaks: prefs.getInt('total_streaks') ?? 0, // Assuming you track this elsewhere
    );
  }

  Future<List<RewardEntity>> getRewards() async {
    // In a real app, this would come from a database or a config file.
    return [
      RewardEntity(name: 'First Steps', description: 'Complete your first test.', xpThreshold: 10),
      RewardEntity(name: '5-Day Streak', description: 'Complete tests for 5 consecutive days.', xpThreshold: 50),
      RewardEntity(name: 'Visionary', description: 'Complete all test types.', xpThreshold: 100),
    ];
  }

  Future<void> _checkUnlocks(int xp) async {
    // Logic to unlock badges based on XP thresholds
    // This is a placeholder for more complex logic
  }
}
