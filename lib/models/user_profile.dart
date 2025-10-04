import 'package:flutter/foundation.dart';

enum UserType {
  athlete,
  general,
  officeWorker,
}

class UserProfile {
  final String name;
  final int age;
  final UserType userType;
  Map<String, double> progress = {};

  UserProfile({
    required this.name,
    required this.age,
    required this.userType,
  });
}
