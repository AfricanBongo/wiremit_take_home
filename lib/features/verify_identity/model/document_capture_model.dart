import 'dart:typed_data';

import 'package:equatable/equatable.dart';

enum DocumentType {
  passport,
  nationalId,
  licence;

  String get displayName {
    switch (this) {
      case DocumentType.passport:
        return 'Passport';
      case DocumentType.nationalId:
        return 'National ID';
      case DocumentType.licence:
        return 'Licence';
    }
  }

  /// Label shown on the review screen, e.g. "Passport photo page"
  String get reviewLabel {
    switch (this) {
      case DocumentType.passport:
        return 'Passport photo page';
      case DocumentType.nationalId:
        return 'National ID';
      case DocumentType.licence:
        return "Driver's licence";
    }
  }
}

enum CaptureSource { camera, file }

/// Holds the captured document image and its encrypted location on disk
class CapturedDocument with Equatable {
  final Uint8List imageBytes;
  final String encryptedPath;
  final CaptureSource source;

  const CapturedDocument({
    required this.imageBytes,
    required this.encryptedPath,
    required this.source,
  });

  @override
  List<Object?> get props => [encryptedPath, source];
}
