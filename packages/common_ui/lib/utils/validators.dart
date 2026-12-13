class InvalidOtpException implements Exception {
  final String message;
  InvalidOtpException(this.message);
}

class OtpFailureException implements Exception {
  final String message;
  OtpFailureException(this.message);
}

class InvalidFileException implements Exception {
  final String message;
  InvalidFileException(this.message);
}

class OtpValidator {
  static const _failureCode = '000000';
  static const maxAttempts = 3;

  /// Returns null if valid, or an error message.
  static String? validate(String code){
    if (code.length != 6) throw InvalidOtpException('Code must be 6 digits');
    if (!RegExp(r'^\d{6}$').hasMatch(code)) throw InvalidOtpException('Code must be numeric');
    if (code == _failureCode) throw OtpFailureException('Verification failed. Please try again');
    return null;
  }

  /// Returns true when the attempt count has reached the limit.
  static bool isBlocked(int attempts) => attempts >= maxAttempts;
}

class FileValidator {
  static const allowedExtensions = ['jpg', 'jpeg', 'png', 'pdf'];
  static const maxSizeBytes = 5 * 1024 * 1024; // 5 MB

  /// Returns null if valid, or an error message.
  static String? validate({
    required String fileName,
    required int sizeInBytes,
  }) {
    final ext = fileName.split('.').last.toLowerCase();
    if (!allowedExtensions.contains(ext)) {
      throw InvalidFileException('File type not allowed. Allowed types: ${allowedExtensions.join(', ')}');
    }
    if (sizeInBytes > maxSizeBytes) {
      throw InvalidFileException('File must be under 5 MB');
    }
    return null;
  }
}
