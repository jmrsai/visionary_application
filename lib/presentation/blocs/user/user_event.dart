part of 'user_bloc.dart';

@immutable
abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object> get props => [];
}

class LoadUser extends UserEvent {}

class UpdateUser extends UserEvent {
  final Map<String, dynamic> userData;

  const UpdateUser(this.userData);

  @override
  List<Object> get props => [userData];
}
