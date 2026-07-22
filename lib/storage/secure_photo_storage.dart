import 'dart:io';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

class SecurePhotoStorage {
  static const _storage = FlutterSecureStorage();
  static const _keyAlias = 'photo_encryption_key_v1';

  static Future<enc.Key> _getOrCreateKey() async {
    final existing = await _storage.read(key: _keyAlias);
    if (existing != null) return enc.Key.fromBase64(existing);
    final newKey = enc.Key.fromSecureRandom(32);
    await _storage.write(key: _keyAlias, value: newKey.base64);
    return newKey;
  }

  static Future<String> saveEncrypted(Uint8List jpegBytes) async {
    final key = await _getOrCreateKey();
    final iv = enc.IV.fromSecureRandom(16);
    final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
    final encrypted = encrypter.encryptBytes(jpegBytes, iv: iv);

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/capture_${DateTime.now().millisecondsSinceEpoch}.enc');
    final payload = BytesBuilder()..add(iv.bytes)..add(encrypted.bytes);
    await file.writeAsBytes(payload.toBytes());
    return file.path;
  }
}