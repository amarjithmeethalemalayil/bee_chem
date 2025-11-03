part of 'add_user_bloc.dart';

@immutable
sealed class AddUserState {}

final class AddUserInitial extends AddUserState {}

class AddUserLoading extends AddUserState {}

class AddUserSuccess extends AddUserState {}

class UserRoleLoading extends AddUserState {}

class UserRoleLoaded extends AddUserState {
  final List<RolesEntity> roles;
  UserRoleLoaded(this.roles);
}

class LocationFetching extends AddUserState {}

class LocationLoaded extends AddUserState {
  final LocationEntity location;
  LocationLoaded(this.location);
}

class LocationFetchError extends AddUserState {
  final String message;
  LocationFetchError({required this.message});
}

class UserRoleFetchingError extends AddUserState {
  final String message;

  UserRoleFetchingError({required this.message});
}

class AddUserError extends AddUserState {
  final String message;
  AddUserError(this.message);
}
