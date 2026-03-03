import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/core/config/app_config.dart';
import 'package:creator_platform/core/config/locale_config.dart';
import 'package:creator_platform/core/di/injection_container.dart';
import 'package:creator_platform/core/router/app_router.dart';
import 'package:creator_platform/core/theme/app_theme.dart';
import 'package:creator_platform/presentation/bloc/auth/auth_bloc.dart';
import 'package:creator_platform/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Initialize app config FIRST (before dependencies that use it)
  await AppConfig.initialize();

  // Initialize dependencies (Dio needs AppConfig.apiBaseUrl)
  await initializeDependencies();

  runApp(const CreatorPlatformApp());
}

class CreatorPlatformApp extends StatefulWidget {
  const CreatorPlatformApp({super.key});

  @override
  State<CreatorPlatformApp> createState() => _CreatorPlatformAppState();
}

class _CreatorPlatformAppState extends State<CreatorPlatformApp> {
  late final AuthBloc _authBloc;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
    _router = AppRouter.createRouter(_authBloc);

    // Différer la vérification d'authentification pour ne pas bloquer le démarrage
    // Attendre que l'UI soit complètement montée avant de vérifier l'auth
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Attendre encore un peu pour être sûr que tout est prêt
      Future.delayed(const Duration(milliseconds: 500), () {
        _authBloc.add(CheckAuthStatus());
      });
    });
  }

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(
          value: _authBloc,
        ),
      ],
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          // Rediriger vers /login si l'utilisateur n'est plus authentifié
          if (state is AuthUnauthenticated) {
            final currentLocation =
                _router.routerDelegate.currentConfiguration.uri.path;
            if (currentLocation != '/login' && currentLocation != '/register') {
              _router.go('/login');
            }
          }
        },
        child: MaterialApp.router(
          title: 'Creator Platform',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode
              .dark, // Mode sombre par défaut pour l'ambiance chaude et intime

          // Localization configuration
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: LocaleConfig.supportedLocales,
          locale: LocaleConfig.defaultLocale,

          routerConfig: _router,
        ),
      ),
    );
  }
}
