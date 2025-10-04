part of 'medication_bloc.dart';

@immutable
abstract class MedicationEvent extends Equatable {
  const MedicationEvent();

  @override
  List<Object> get props => [];
}

class LoadMedications extends MedicationEvent {}

class UpdateMedication extends MedicationEvent {
  final Medication medication;

  const UpdateMedication(this.medication);

  @override
  List<Object> get props => [medication];
}
