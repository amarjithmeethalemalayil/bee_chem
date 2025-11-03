part of 'add_user_bloc.dart';

@immutable
sealed class AddUserEvent {}

class FetchUserRoles extends AddUserEvent {}

class FetchLocationEvent extends AddUserEvent {}

class SaveTapped extends AddUserEvent {
  final AddUserEntity user;

  SaveTapped({required this.user});
}
