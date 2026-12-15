import 'dart:async';
import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';

part 'show_details_state.dart';

@injectable
class ShowDetailsCubit extends Cubit<ShowDetailsState> {
  final LocalAuthentication _auth;
  Timer? _hideTimer;

  /// Cubit used to control show details state.
  /// Selected a cubit since it is simple enough not to warrant full BLoC overhead.
  ShowDetailsCubit(this._auth) : super(ShowDetailsHidden());

  /// Attempt to show the card details
  ///
  /// It will attempt to authenticate the user using their on-device auth method
  /// If none can be found the details will be just shown for the sake of the
  /// take-home project working.
  Future<void> onMakeVisible() async {
    emit(ShowDetailsInProgress());
    try {
      final canAuthenticate =
          await _auth.canCheckBiometrics || await _auth.isDeviceSupported();

      if (!canAuthenticate) {
        // Since this could be an emulator let's just say the details can be shown
        // if authentication is not available
        _showAndStartTime();
        return;
      }

      final didAuthenticate = await _auth.authenticate(
        localizedReason: 'Authenticate to view your card details',
      );

      if (didAuthenticate) {
        _showAndStartTime();
      } else {
        emit(ShowDetailsHidden());
      }
    } catch (e) {
      emit(
        ShowDetailsFailed(
          'Something went wrong whilst we were trying to authenticate you to view your card details. Please try again',
        ),
      );
    }
  }

  void hideDetails() {
    _hideTimer?.cancel();
    _hideTimer = null;
    emit(ShowDetailsHidden());
  }

  Future<void> _showAndStartTime() async {
    _hideTimer?.cancel();
    emit(ShowDetailsVisible());
    _hideTimer = Timer(const Duration(seconds: 30), hideDetails);
  }

  @override
  Future<void> close() {
    _hideTimer?.cancel();
    return super.close();
  }

  void onAppLifecycleStateChanged(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      hideDetails();
    }
  }
}
