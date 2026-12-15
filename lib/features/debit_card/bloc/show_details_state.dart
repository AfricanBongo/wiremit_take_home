part of 'show_details_cubit.dart';

sealed class ShowDetailsState extends Equatable {
  const ShowDetailsState();
  @override
  List<Object> get props => [];
}

final class ShowDetailsHidden extends ShowDetailsState {
  /// This is the initial and default state of the cubit
  const ShowDetailsHidden();
}

final class ShowDetailsInProgress extends ShowDetailsState {
  const ShowDetailsInProgress();
}

final class ShowDetailsVisible extends ShowDetailsState {
  const ShowDetailsVisible();
}

final class ShowDetailsRejected extends ShowDetailsState {
  const ShowDetailsRejected();
}

final class ShowDetailsFailed extends ShowDetailsState {
  final String message;
  const ShowDetailsFailed(this.message);

  @override
  List<Object> get props => [message];
}
