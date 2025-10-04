import 'package:equatable/equatable.dart';

class Medication extends Equatable {
  final String name;
  final String dosage;
  final String time;
  final bool isTaken;

  const Medication({
    required this.name,
    required this.dosage,
    required this.time,
    this.isTaken = false,
  });

  Medication copyWith({String? name, String? dosage, String? time, bool? isTaken}) {
    return Medication(
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      time: time ?? this.time,
      isTaken: isTaken ?? this.isTaken,
    );
  }

  @override
  List<Object?> get props => [name, dosage, time, isTaken];
}
