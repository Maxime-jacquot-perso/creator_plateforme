import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service pour gérer le stockage sécurisé du JWT token
class TokenService {
  static const String _accessTokenKey = 'access_token';
  final FlutterSecureStorage _storage;

  TokenService(this._storage);

  /// Sauvegarde le token d'accès
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
    print('🔐 [TOKEN] Token sauvegardé');
  }

  /// Récupère le token d'accès
  Future<String?> getAccessToken() async {
    final token = await _storage.read(key: _accessTokenKey);
    if (token != null) {
      print('🔑 [TOKEN] Token récupéré');
    } else {
      print('⚠️ [TOKEN] Aucun token trouvé');
    }
    return token;
  }

  /// Supprime le token d'accès (déconnexion)
  Future<void> deleteAccessToken() async {
    await _storage.delete(key: _accessTokenKey);
    print('🗑️ [TOKEN] Token supprimé');
  }

  /// Vérifie si un token existe
  Future<bool> hasToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  /// Supprime toutes les données stockées
  Future<void> clearAll() async {
    await _storage.deleteAll();
    print('🧹 [TOKEN] Tous les tokens supprimés');
  }
}
