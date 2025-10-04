import 'package:equatable/equatable.dart';

class Medication extends Equatable {
  final String id;
  final String name;
  final String dosage;
  final String frequency;

  const Medication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
  });

  @override
  List<Object?> get props => [id, name, dosage, frequency];
}
