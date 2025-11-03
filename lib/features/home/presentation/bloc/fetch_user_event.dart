part of 'fetch_user_bloc.dart';

@immutable
sealed class FetchUserEvent {}

final class FetchUsersEvent extends FetchUserEvent {}

class SearchUsersEvent extends FetchUserEvent {
  final String query;
  SearchUsersEvent(this.query);
}
