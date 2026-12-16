import 'dart:typed_data';

import 'package:common_ui/utils/validators.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../model/document_capture_model.dart';
import '../repository/image_security_repository.dart';

part 'document_capture_state.dart';

@injectable
class DocumentCaptureCubit extends Cubit<DocumentCaptureState> {
  final ImageSecurityRepository _imageRepo;

  DocumentCaptureCubit(this._imageRepo)
      : super(const DocumentCaptureState());

  void selectDocumentType(DocumentType type) {
    emit(state.copyWith(documentType: type));
  }

  /// Encrypt and store the image from camera capture
  Future<void> captureFromCamera(Uint8List bytes) async {
    emit(state.copyWith(isProcessing: true, clearError: true));

    try {
      final path = await _imageRepo.saveEncrypted(bytes, 'document_capture');
      emit(state.copyWith(
        captured: CapturedDocument(
          imageBytes: bytes,
          encryptedPath: path,
          source: CaptureSource.camera,
        ),
        isProcessing: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isProcessing: false,
        error: 'Failed to process image. Please try again.',
      ));
    }
  }

  /// Validate file constraints then encrypt and store
  Future<void> pickFile(Uint8List bytes, String fileName) async {
    final validationError = FileValidator.validate(
      fileName: fileName,
      sizeInBytes: bytes.length,
    );

    if (validationError != null) {
      emit(state.copyWith(error: validationError));
      return;
    }

    emit(state.copyWith(isProcessing: true, clearError: true));

    try {
      final path = await _imageRepo.saveEncrypted(bytes, 'document_upload');
      emit(state.copyWith(
        captured: CapturedDocument(
          imageBytes: bytes,
          encryptedPath: path,
          source: CaptureSource.file,
        ),
        isProcessing: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isProcessing: false,
        error: 'Failed to process file. Please try again.',
      ));
    }
  }

  /// Discard current capture and delete its encrypted file
  Future<void> clearCapture() async {
    emit(const DocumentCaptureState());
  }
}
