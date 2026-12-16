part of 'review_submit_cubit.dart';

class ReviewSubmitState extends Equatable {
  final String documentPath;
  final String selfiePath;
  final DocumentType documentType;
  final Uint8List? documentThumbnail;
  final Uint8List? selfieThumbnail;
  final bool consentGiven;
  final bool isSubmitting;
  final bool isSubmitted;
  final String? error;

  const ReviewSubmitState({
    required this.documentPath,
    required this.selfiePath,
    required this.documentType,
    this.documentThumbnail,
    this.selfieThumbnail,
    this.consentGiven = false,
    this.isSubmitting = false,
    this.isSubmitted = false,
    this.error,
  });

  bool get canSubmit => consentGiven && !isSubmitting;

  /// Label shown on the document review card, matches the document type selected
  String get documentLabel => documentType.reviewLabel;

  ReviewSubmitState copyWith({
    Uint8List? documentThumbnail,
    Uint8List? selfieThumbnail,
    bool? consentGiven,
    bool? isSubmitting,
    bool? isSubmitted,
    String? error,
    bool clearError = false,
  }) {
    return ReviewSubmitState(
      documentPath: documentPath,
      selfiePath: selfiePath,
      documentType: documentType,
      documentThumbnail: documentThumbnail ?? this.documentThumbnail,
      selfieThumbnail: selfieThumbnail ?? this.selfieThumbnail,
      consentGiven: consentGiven ?? this.consentGiven,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
        documentPath,
        selfiePath,
        documentType,
        documentThumbnail,
        selfieThumbnail,
        consentGiven,
        isSubmitting,
        isSubmitted,
        error,
      ];
}
