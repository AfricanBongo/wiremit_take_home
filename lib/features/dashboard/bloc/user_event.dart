part of 'user_bloc.dart';

sealed class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [identityHashCode(this)];
}

final class UserRequested extends UserEvent {
  const UserRequested();
}

final class UserFailureForced extends UserEvent {
  const UserFailureForced();
}
