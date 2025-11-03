part of 'fetch_user_bloc.dart';

@immutable
sealed class FetchUserState {}

final class FetchUserInitial extends FetchUserState {}

final class FetchUserLoading extends FetchUserState {}

final class FetchUserLoaded extends FetchUserState {
  final List<UserDataEntity> users;
  FetchUserLoaded(this.users);
}

class SearchUserLoaded extends FetchUserState {
  final List<UserDataEntity> users;
  SearchUserLoaded({required this.users});
}

final class FetchUserError extends FetchUserState {
  final String message;
  FetchUserError(this.message);
}
