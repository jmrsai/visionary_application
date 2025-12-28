import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

import 'package:visionary_app/data/models/medication_model.dart';
import 'package:visionary_app/domain/entities/medication_entity.dart';

class MedicationService {
  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  static const String _prefsKey = 'medications';

  Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings();
    const InitializationSettings settings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _notifications.initialize(settings);
    tz.initializeTimeZones();
  }

  Future<void> addMedication(MedicationEntity med) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_prefsKey) ?? [];
    List<MedicationModel> meds = jsonList.map((json) => MedicationModel.fromJson(jsonDecode(json))).toList();
    meds.add(MedicationModel.fromEntity(med));
    await prefs.setStringList(_prefsKey, meds.map((m) => jsonEncode(m.toJson())).toList());
    await _scheduleReminders(med);
  }

    Future<void> _scheduleReminders(MedicationEntity med) async {
    final location = tz.local;

    // Helper to schedule a single notification
    Future<void> scheduleNotification(DateTime scheduledTime, int id, String title, String body) async {
      final tz.TZDateTime tzScheduledTime = tz.TZDateTime.from(scheduledTime, location);

      // Check if the scheduled time is in the future
      if (tzScheduledTime.isAfter(tz.TZDateTime.now(location))) {
        await _notifications.zonedSchedule(
          id,
          title,
          body,
          tzScheduledTime,
          const NotificationDetails(
            android: AndroidNotificationDetails(
                'medication_channel_id', 'Medication Reminders',
                channelDescription: 'Reminders to take medications',
                importance: Importance.max,
                priority: Priority.high),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        );
      }
    }

    // Schedule for time1
    await scheduleNotification(
        med.time1,
        med.id.hashCode, // Use a unique part of the ID
        'Medication Reminder',
        'Time to take ${med.name} (${med.dosage})');

    // Schedule for time2 if it exists
    if (med.time2 != null) {
      await scheduleNotification(
          med.time2!,
          med.id.hashCode + 1, // Ensure a unique ID for the second notification
          'Medication Reminder',
          'Time to take ${med.name} (${med.dosage})');
    }
  }


  Future<List<MedicationEntity>> getMedications() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_prefsKey) ?? [];
    return jsonList.map((json) => MedicationModel.fromJson(jsonDecode(json)) as MedicationEntity).toList();
  }
}
