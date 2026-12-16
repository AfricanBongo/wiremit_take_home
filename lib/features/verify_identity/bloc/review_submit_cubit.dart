import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../dashboard/bloc/settings_bloc.dart';
import '../../dashboard/model/settings_model.dart';
import '../model/document_capture_model.dart';
import '../repository/image_security_repository.dart';

part 'review_submit_state.dart';

/// Not registered with injectable since it requires nav args at construction.
/// Created manually in the presentation layer with BlocProvider.
class ReviewSubmitCubit extends Cubit<ReviewSubmitState> {
  final ImageSecurityRepository _imageRepo;
  final SettingsBloc _settingsBloc;

  ReviewSubmitCubit({
    required ImageSecurityRepository imageRepo,
    required SettingsBloc settingsBloc,
    required String documentPath,
    required String selfiePath,
    required DocumentType documentType,
  })  : _imageRepo = imageRepo,
        _settingsBloc = settingsBloc,
        super(ReviewSubmitState(
          documentPath: documentPath,
          selfiePath: selfiePath,
          documentType: documentType,
        ));

  /// Decrypt both images for thumbnail preview on the review screen
  Future<void> loadThumbnails() async {
    try {
      final documentBytes = await _imageRepo.readDecrypted(state.documentPath);
      final selfieBytes = await _imageRepo.readDecrypted(state.selfiePath);

      emit(state.copyWith(
        documentThumbnail: documentBytes,
        selfieThumbnail: selfieBytes,
      ));
    } catch (e) {
      emit(state.copyWith(
        error: 'Failed to load your photos. Please retake them.',
      ));
    }
  }

  void toggleConsent() {
    emit(state.copyWith(consentGiven: !state.consentGiven));
  }

  /// Update identity status to verified, then clean up encrypted files
  Future<void> submit() async {
    if (!state.canSubmit) return;

    emit(state.copyWith(isSubmitting: true, clearError: true));

    try {
      // Simulate a brief submission delay
      await Future.delayed(const Duration(seconds: 2));

      final currentSettings = _settingsBloc.state;
      if (currentSettings is SettingsLoadSuccess) {
        _settingsBloc.add(SettingsUpdated(
          currentSettings.settings.copyWith(
            identityStatus: IdentityStatus.verified,
          ),
        ));
      }

      await _imageRepo.deleteAll();

      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } catch (e) {
      emit(state.copyWith(
        isSubmitting: false,
        error: 'Submission failed. Please try again.',
      ));
    }
  }
}
