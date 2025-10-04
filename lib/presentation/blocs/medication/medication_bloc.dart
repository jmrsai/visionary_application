import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:visionary/models/medication.dart';

part 'medication_event.dart';
part 'medication_state.dart';

@injectable
class MedicationBloc extends HydratedBloc<MedicationEvent, MedicationState> {
  MedicationBloc() : super(MedicationInitial()) {
    on<LoadMedications>((event, emit) {
      const List<Medication> medications = [
        Medication(name: 'Latanoprost', dosage: '1 drop in each eye', time: '9:00 PM'),
        Medication(name: 'Timolol', dosage: '1 drop in left eye', time: '9:00 AM'),
      ];
      emit(const MedicationLoaded(medications));
    });

    on<UpdateMedication>((event, emit) {
      final state = this.state;
      if (state is MedicationLoaded) {
        final List<Medication> updatedMedications = state.medications.map((med) {
          return med.name == event.medication.name ? event.medication : med;
        }).toList();
        emit(MedicationLoaded(updatedMedications));
      }
    });
  }

  @override
  MedicationState? fromJson(Map<String, dynamic> json) {
    try {
      final medications = (json['medications'] as List)
          .map((e) => Medication(
                name: e['name'] as String,
                dosage: e['dosage'] as String,
                time: e['time'] as String,
                isTaken: e['isTaken'] as bool,
              ))
          .toList();
      return MedicationLoaded(medications);
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(MedicationState state) {
    if (state is MedicationLoaded) {
      final medications = state.medications
          .map((e) => {
                'name': e.name,
                'dosage': e.dosage,
                'time': e.time,
                'isTaken': e.isTaken,
              })
          .toList();
      return {'medications': medications};
    } else {
      return null;
    }
  }
}
