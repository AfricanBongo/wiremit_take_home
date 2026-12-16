import 'dart:typed_data';

abstract class ImageSecurityRepository {
  /// Encrypt image bytes with AES-GCM and write to temp storage.
  /// Returns the encrypted file path.
  Future<String> saveEncrypted(Uint8List bytes, String name);

  /// Read and decrypt an encrypted file back to raw bytes.
  Future<Uint8List> readDecrypted(String path);

  /// Delete all encrypted files and wipe the encryption key.
  Future<void> deleteAll();
}
