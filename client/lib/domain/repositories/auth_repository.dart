import 'package:creator_platform/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> register(
    String email,
    String password,
    String username,
    UserRole role, {
    required String firstName,
    required String lastName,
    required DateTime birthDate,
  });
  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
  Future<void> refreshToken();
}

