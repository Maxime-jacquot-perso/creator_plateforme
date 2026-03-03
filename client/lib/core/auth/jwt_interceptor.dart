import 'package:dio/dio.dart';
import 'package:creator_platform/core/auth/token_service.dart';

/// Intercepteur Dio pour ajouter automatiquement le JWT token dans les headers
class JwtInterceptor extends Interceptor {
  final TokenService tokenService;

  JwtInterceptor(this.tokenService);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Routes publiques qui ne nécessitent pas de token
    final publicRoutes = [
      '/auth/login',
      '/auth/register',
    ];

    final isPublicRoute = publicRoutes.any(
      (route) => options.path.endsWith(route),
    );

    // Si ce n'est pas une route publique, ajouter le token
    if (!isPublicRoute) {
      final token = await tokenService.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
        print('🔒 [JWT] Token ajouté au header Authorization');
      }
    }

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Si l'erreur est 401 (Unauthorized), le token est invalide ou expiré
    if (err.response?.statusCode == 401) {
      print('⚠️ [JWT] Token invalide ou expiré (401)');
      // Supprimer le token invalide
      tokenService.deleteAccessToken();
    }

    return handler.next(err);
  }
}
