part of 'document_capture_cubit.dart';

class DocumentCaptureState extends Equatable {
  final DocumentType documentType;
  final CapturedDocument? captured;
  final String? error;
  final bool isProcessing;

  const DocumentCaptureState({
    this.documentType = DocumentType.passport,
    this.captured,
    this.error,
    this.isProcessing = false,
  });

  bool get hasCapture => captured != null;

  DocumentCaptureState copyWith({
    DocumentType? documentType,
    CapturedDocument? captured,
    String? error,
    bool? isProcessing,
    bool clearError = false,
  }) {
    return DocumentCaptureState(
      documentType: documentType ?? this.documentType,
      captured: captured ?? this.captured,
      error: clearError ? null : (error ?? this.error),
      isProcessing: isProcessing ?? this.isProcessing,
    );
  }

  @override
  List<Object?> get props => [documentType, captured, error, isProcessing];
}
