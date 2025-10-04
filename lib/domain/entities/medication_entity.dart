import 'package:flutter/foundation.dart';

@immutable
class MedicationEntity {
  final String id;
  final String name;
  final String dosage;
  final DateTime time1;
  final DateTime? time2;

  const MedicationEntity({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time1,
    this.time2,
  });
}
