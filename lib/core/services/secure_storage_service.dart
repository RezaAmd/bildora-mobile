import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:bildora/core/storage/storage_keys.dart';
import 'package:bildora/features/auth/domain/models/auth_user.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService(this._storage);

  Future<void> saveAuthUser(AuthUser user) async {
    await Future.wait([
      _storage.write(key: StorageKeys.accessToken, value: user.token),
      _storage.write(key: StorageKeys.refreshToken, value: user.refreshToken),
      _storage.write(
        key: StorageKeys.tokenExpiry,
        value: user.tokenExpiry.millisecondsSinceEpoch.toString(),
      ),
      _storage.write(
        key: StorageKeys.refreshTokenExpiry,
        value: user.refreshTokenExpiry.millisecondsSinceEpoch.toString(),
      ),
    ]);
  }

  Future<AuthUser?> getAuthUser() async {
    final token = await _storage.read(key: StorageKeys.accessToken);
    final refreshToken = await _storage.read(key: StorageKeys.refreshToken);
    final tokenExpiry = await _storage.read(key: StorageKeys.tokenExpiry);
    final refreshTokenExpiry =
        await _storage.read(key: StorageKeys.refreshTokenExpiry);

    if (token == null ||
        refreshToken == null ||
        tokenExpiry == null ||
        refreshTokenExpiry == null) {
      return null;
    }

    return AuthUser(
      token: token,
      tokenExpiry: DateTime.fromMillisecondsSinceEpoch(
        int.parse(tokenExpiry),
      ),
      refreshToken: refreshToken,
      refreshTokenExpiry: DateTime.fromMillisecondsSinceEpoch(
        int.parse(refreshTokenExpiry),
      ),
    );
  }

  Future<void> clearAuthUser() async {
    await Future.wait([
      _storage.delete(key: StorageKeys.accessToken),
      _storage.delete(key: StorageKeys.refreshToken),
      _storage.delete(key: StorageKeys.tokenExpiry),
      _storage.delete(key: StorageKeys.refreshTokenExpiry),
      _storage.delete(key: StorageKeys.userId),
      _storage.delete(key: StorageKeys.username),
    ]);
  }
}
