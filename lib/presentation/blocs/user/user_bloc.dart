import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:meta/meta.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends HydratedBloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial()) {
    on<LoadUser>((event, emit) {
      // In a real app, you would load the user from a repository
      const userData = {
        'name': 'John Doe',
        'email': 'john.doe@example.com',
      };
      emit(const UserLoaded(userData));
    });

    on<UpdateUser>((event, emit) {
      emit(UserLoaded(event.userData));
    });
  }

  @override
  UserState? fromJson(Map<String, dynamic> json) {
    try {
      final userData = json['userData'] as Map<String, dynamic>;
      return UserLoaded(userData);
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(UserState state) {
    if (state is UserLoaded) {
      return {'userData': state.userData};
    } else {
      return null;
    }
  }
}
