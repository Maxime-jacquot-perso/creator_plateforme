import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:creator_platform/core/config/app_config.dart';
import 'package:creator_platform/core/auth/token_service.dart';
import 'package:creator_platform/core/auth/jwt_interceptor.dart';
import 'package:creator_platform/data/datasources/remote/api_service.dart';
import 'package:creator_platform/data/repositories/auth_repository_impl.dart';
import 'package:creator_platform/data/repositories/creator_repository_impl.dart';
import 'package:creator_platform/data/repositories/agency_repository_impl.dart';
import 'package:creator_platform/data/repositories/content_repository_impl.dart';
import 'package:creator_platform/data/repositories/referral_repository_impl.dart';
import 'package:creator_platform/domain/repositories/auth_repository.dart';
import 'package:creator_platform/domain/repositories/creator_repository.dart';
import 'package:creator_platform/domain/repositories/agency_repository.dart';
import 'package:creator_platform/domain/repositories/content_repository.dart';
import 'package:creator_platform/domain/repositories/referral_repository.dart';
import 'package:creator_platform/presentation/bloc/auth/auth_bloc.dart';
import 'package:creator_platform/presentation/bloc/creator/creator_bloc.dart';
import 'package:creator_platform/presentation/bloc/agency/agency_bloc.dart';
import 'package:creator_platform/presentation/bloc/content/content_bloc.dart';
import 'package:creator_platform/presentation/bloc/referral/referral_bloc.dart';
import 'package:creator_platform/core/security/screenshot_protection_service.dart';
import 'package:creator_platform/core/security/watermark_service.dart';

final getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  // External - Secure Storage
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  getIt.registerLazySingleton<FlutterSecureStorage>(() => secureStorage);

  // Token Service
  getIt.registerLazySingleton<TokenService>(
    () => TokenService(getIt<FlutterSecureStorage>()),
  );

  // External - Dio with JWT Interceptor
  getIt.registerLazySingleton<Dio>(
    () {
      final dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.apiBaseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      // Ajouter l'intercepteur JWT AVANT le logger
      dio.interceptors.add(JwtInterceptor(getIt<TokenService>()));

      // Ajouter un interceptor pour logger les requêtes et réponses
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            print('📤 [HTTP REQUEST] ${options.method} ${options.uri}');
            print('   Headers: ${options.headers}');
            print('   Data: ${options.data}');
            print('   Query Parameters: ${options.queryParameters}');
            return handler.next(options);
          },
          onResponse: (response, handler) {
            print('📥 [HTTP RESPONSE] ${response.statusCode} ${response.requestOptions.uri}');
            print('   Data: ${response.data}');
            return handler.next(response);
          },
          onError: (error, handler) {
            print('❌ [HTTP ERROR] ${error.type}');
            print('   URL: ${error.requestOptions.uri}');
            print('   Method: ${error.requestOptions.method}');
            print('   Status Code: ${error.response?.statusCode}');
            print('   Status Message: ${error.response?.statusMessage}');
            print('   Response Data: ${error.response?.data}');
            print('   Request Data: ${error.requestOptions.data}');
            print('   Error Message: ${error.message}');
            return handler.next(error);
          },
        ),
      );

      return dio;
    },
  );

  // Services
  getIt.registerLazySingleton<ApiService>(
    () => ApiService(getIt<Dio>()),
  );
  
  getIt.registerLazySingleton<ScreenshotProtectionService>(
    () => ScreenshotProtectionService(),
  );
  
  getIt.registerLazySingleton<WatermarkService>(
    () => WatermarkService(),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<ApiService>(), getIt<TokenService>()),
  );
  
  getIt.registerLazySingleton<CreatorRepository>(
    () => CreatorRepositoryImpl(getIt<ApiService>()),
  );
  
  getIt.registerLazySingleton<AgencyRepository>(
    () => AgencyRepositoryImpl(getIt<ApiService>()),
  );
  
  getIt.registerLazySingleton<ContentRepository>(
    () => ContentRepositoryImpl(getIt<ApiService>()),
  );
  
  getIt.registerLazySingleton<ReferralRepository>(
    () => ReferralRepositoryImpl(getIt<ApiService>()),
  );

  // BLoCs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(getIt<AuthRepository>()),
  );
  
  getIt.registerFactory<CreatorBloc>(
    () => CreatorBloc(getIt<CreatorRepository>()),
  );
  
  getIt.registerFactory<AgencyBloc>(
    () => AgencyBloc(getIt<AgencyRepository>()),
  );
  
  getIt.registerFactory<ContentBloc>(
    () => ContentBloc(getIt<ContentRepository>()),
  );
  
  getIt.registerFactory<ReferralBloc>(
    () => ReferralBloc(getIt<ReferralRepository>()),
  );
}

