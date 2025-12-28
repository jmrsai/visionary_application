import 'dart:convert';
import 'package:visionary_app/domain/entities/medication_entity.dart';

class MedicationModel extends MedicationEntity {
  const MedicationModel({
    required super.id,
    required super.name,
    required super.dosage,
    required super.time1,
    super.time2,
  });

  factory MedicationModel.fromEntity(MedicationEntity entity) {
    return MedicationModel(
      id: entity.id,
      name: entity.name,
      dosage: entity.dosage,
      time1: entity.time1,
      time2: entity.time2,
    );
  }

  factory MedicationModel.fromJson(Map<String, dynamic> json) {
    return MedicationModel(
      id: json['id'],
      name: json['name'],
      dosage: json['dosage'],
      time1: DateTime.parse(json['time1']),
      time2: json['time2'] != null ? DateTime.parse(json['time2']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'time1': time1.toIso8601String(),
      'time2': time2?.toIso8601String(),
    };
  }

  String toJsonString() => jsonEncode(toJson());

  factory MedicationModel.fromJsonString(String jsonString) => MedicationModel.fromJson(jsonDecode(jsonString));
}
