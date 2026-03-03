import 'package:dio/dio.dart';
import 'package:creator_platform/core/auth/token_service.dart';
import 'package:creator_platform/data/datasources/remote/api_service.dart';
import 'package:creator_platform/domain/entities/user_entity.dart';
import 'package:creator_platform/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService apiService;
  final TokenService tokenService;

  AuthRepositoryImpl(this.apiService, this.tokenService);

  @override
  Future<UserEntity> login(String email, String password) async {
    try {
      final response = await apiService.login({
        'email': email,
        'password': password,
      });

      final responseMap = response as Map<String, dynamic>;

      // Vérifier si la réponse contient un token JWT
      if (responseMap.containsKey('accessToken')) {
        final token = responseMap['accessToken'] as String;
        await tokenService.saveAccessToken(token);
        print('✅ [AUTH] Token JWT sauvegardé');

        // Extraire les données utilisateur
        final userData = responseMap['user'] as Map<String, dynamic>;
        return _mapToUserEntity(userData);
      } else {
        // Ancien format (sans JWT) - pour compatibilité
        print('⚠️ [AUTH] Réponse sans JWT token (ancien format)');
        return _mapToUserEntity(responseMap);
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  @override
  Future<UserEntity> register(
    String email,
    String password,
    String username,
    UserRole role, {
    required String firstName,
    required String lastName,
    required DateTime birthDate,
  }) async {
    try {
      // Formater la date au format YYYY-MM-DD pour le backend
      final formattedDate =
          '${birthDate.year}-${birthDate.month.toString().padLeft(2, '0')}-${birthDate.day.toString().padLeft(2, '0')}';

      final userData = {
        'email': email,
        'password': password,
        'username': username,
        'userRole': role.toString().split('.').last.toUpperCase(),
        'firstName': firstName,
        'lastName': lastName,
        'birthDate': formattedDate,
      };

      print('🔵 [AUTH] Tentative d\'inscription avec les données:');
      print('   Email: $email');
      print('   Username: $username');
      print('   Role: ${userData['userRole']}');
      print('   FirstName: $firstName');
      print('   LastName: $lastName');
      print('   BirthDate: $formattedDate');
      print('   Données complètes: $userData');

      final response = await apiService.register(userData);

      print('✅ [AUTH] Inscription réussie: $response');
      return _mapToUserEntity(response as Map<String, dynamic>);
    } on DioException catch (e) {
      print('❌ [AUTH] Erreur Dio lors de l\'inscription:');
      print('   Type: ${e.type}');
      print('   Message: ${e.message}');
      print('   Status Code: ${e.response?.statusCode}');
      print('   Status Message: ${e.response?.statusMessage}');
      print('   Response Data: ${e.response?.data}');
      print('   Request Path: ${e.requestOptions.path}');
      print('   Request Data: ${e.requestOptions.data}');

      String errorMessage = 'Erreur d\'inscription';
      if (e.response != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          // Essayer d'extraire le message d'erreur du backend
          if (data.containsKey('message')) {
            if (data['message'] is List) {
              errorMessage = (data['message'] as List).join(', ');
            } else {
              errorMessage = data['message'].toString();
            }
          } else if (data.containsKey('error')) {
            errorMessage = data['error'].toString();
          }
        } else if (data is String) {
          errorMessage = data;
        }
      } else {
        errorMessage = e.message ?? 'Erreur de connexion au serveur';
      }

      throw Exception(errorMessage);
    } catch (e, stackTrace) {
      print('❌ [AUTH] Erreur inattendue lors de l\'inscription:');
      print('   Erreur: $e');
      print('   StackTrace: $stackTrace');
      throw Exception('Erreur d\'inscription: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      // Supprimer le token localement
      await tokenService.deleteAccessToken();
      print('🚪 [AUTH] Token supprimé localement');

      // Appeler l'API de logout (optionnel, pour invalider le token côté serveur)
      try {
        await apiService.logout();
      } catch (e) {
        print('⚠️ [AUTH] Erreur lors de l\'appel API logout: $e');
        // On continue même si l'API échoue, car le token est déjà supprimé localement
      }
    } catch (e) {
      throw Exception('Erreur de déconnexion: $e');
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      final response = await apiService.getCurrentUser();
      if (response == null) return null;
      return _mapToUserEntity(response as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> refreshToken() async {
    // TODO: Implémenter le refresh token
  }

  UserEntity _mapToUserEntity(Map<String, dynamic> json) {
    print('🔍 [AUTH] Mapping de la réponse utilisateur:');
    print('   JSON reçu: $json');
    print('   Clés disponibles: ${json.keys.toList()}');

    // Le backend ne retourne pas l'email pour des raisons de sécurité (hashEmail utilisé)
    final email = json['email'] as String?;

    // Vérifier que les champs obligatoires existent
    if (json['id'] == null) {
      throw Exception('ID utilisateur manquant dans la réponse');
    }
    if (json['username'] == null) {
      throw Exception('Username manquant dans la réponse');
    }
    if (json['role'] == null) {
      throw Exception('Role manquant dans la réponse');
    }
    if (json['createdAt'] == null) {
      throw Exception('createdAt manquant dans la réponse');
    }

    try {
      final user = UserEntity(
        id: json['id'] as String,
        email: email,
        username: json['username'] as String,
        role: _parseRole(json['role'] as String),
        displayName: json['displayName'] as String?,
        avatarUrl: json['avatarUrl'] as String?,
        createdAt: DateTime.parse(json['createdAt'] as String),
        isVerified: json['isVerified'] as bool? ?? false,
        creatorId: json['creatorId'] as String?,
        isPrivateProfile: json['isPrivateProfile'] as bool?,
        followerCount: json['followerCount'] as int?,
        agencyId: json['agencyId'] as String?,
        managedCreatorIds: json['managedCreatorIds'] != null
            ? List<String>.from(json['managedCreatorIds'])
            : null,
      );
      print('✅ [AUTH] Mapping réussi: ${user.id} - ${user.username}');
      return user;
    } catch (e, stackTrace) {
      print('❌ [AUTH] Erreur lors du mapping:');
      print('   Erreur: $e');
      print('   StackTrace: $stackTrace');
      rethrow;
    }
  }

  UserRole _parseRole(String role) {
    switch (role.toLowerCase()) {
      case 'creator':
        return UserRole.creator;
      case 'agency':
        return UserRole.agency;
      default:
        return UserRole.client;
    }
  }
}
