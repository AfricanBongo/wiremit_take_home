import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

import 'image_security_repository.dart';

const _aesKeyStorageKey = 'identity_verification_aes_key';
const _storageDirName = 'identity_verification';

@LazySingleton(as: ImageSecurityRepository)
class ImageSecurityRepositoryImpl implements ImageSecurityRepository {
  final FlutterSecureStorage _secureStorage;
  final AesGcm _algorithm = AesGcm.with256bits();

  /// Track encrypted file paths so we can clean up on abandon or submit
  final List<String> _encryptedPaths = [];

  ImageSecurityRepositoryImpl(this._secureStorage);

  Future<Directory> get _storageDir async {
    final tempDir = await getTemporaryDirectory();
    final dir = Directory('${tempDir.path}/$_storageDirName');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  /// Retrieve or generate the AES-256 key for this verification session
  Future<SecretKey> _getOrCreateKey() async {
    final stored = await _secureStorage.read(key: _aesKeyStorageKey);

    if (stored != null) {
      final bytes = base64Decode(stored);
      return SecretKeyData(bytes);
    }

    final secretKey = await _algorithm.newSecretKey();
    final keyBytes = await secretKey.extractBytes();
    await _secureStorage.write(
      key: _aesKeyStorageKey,
      value: base64Encode(keyBytes),
    );
    return secretKey;
  }

  @override
  Future<String> saveEncrypted(Uint8List bytes, String name) async {
    final secretKey = await _getOrCreateKey();
    final secretBox = await _algorithm.encrypt(
      bytes,
      secretKey: secretKey,
    );

    // Concatenate nonce + cipherText + mac for single-file storage
    final concatenated = secretBox.concatenation();

    final dir = await _storageDir;
    final filePath = '${dir.path}/$name.enc';
    final file = File(filePath);
    await file.writeAsBytes(concatenated);

    _encryptedPaths.add(filePath);
    return filePath;
  }

  @override
  Future<Uint8List> readDecrypted(String path) async {
    final file = File(path);
    final concatenated = await file.readAsBytes();

    final secretKey = await _getOrCreateKey();

    // AES-GCM nonce is 12 bytes, MAC is 16 bytes, rest is cipherText
    final secretBox = SecretBox.fromConcatenation(
      concatenated,
      nonceLength: 12,
      macLength: 16,
    );

    final decrypted = await _algorithm.decrypt(
      secretBox,
      secretKey: secretKey,
    );

    return Uint8List.fromList(decrypted);
  }

  @override
  Future<void> deleteAll() async {
    // Delete all tracked encrypted files
    for (final path in _encryptedPaths) {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }
    _encryptedPaths.clear();

    // Remove the storage directory if it exists
    try {
      final dir = await _storageDir;
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    } catch (_) {
      // Best-effort cleanup
    }

    // Wipe the encryption key
    await _secureStorage.delete(key: _aesKeyStorageKey);
  }
}
