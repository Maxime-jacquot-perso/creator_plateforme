import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/screens/auth/login_screen.dart';
import 'package:creator_platform/presentation/screens/auth/register_screen.dart';
import 'package:creator_platform/presentation/screens/mobile/home_screen.dart';
import 'package:creator_platform/presentation/screens/mobile/creator_profile_screen.dart';
import 'package:creator_platform/presentation/screens/mobile/content_viewer_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/creator_dashboard_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/agency_dashboard_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/creator_analytics_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/agency_analytics_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/content_management_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/create_post_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/referral_management_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/monetization_screen.dart';
import 'package:creator_platform/presentation/screens/desktop/agency_monetization_screen.dart';
import 'package:creator_platform/presentation/bloc/auth/auth_bloc.dart';
import 'package:creator_platform/domain/entities/user_entity.dart';

class AppRouter {
  static GoRouter createRouter(AuthBloc authBloc) {
    return GoRouter(
      initialLocation: '/login',
      redirect: (context, state) {
        final authState = authBloc.state;
        final isAuthenticated = authState is AuthAuthenticated;
        final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/register';
        
        // Si l'utilisateur n'est pas authentifié et essaie d'accéder à une route protégée
        if (!isAuthenticated && !isAuthRoute) {
          return '/login';
        }
        
        // Si l'utilisateur est authentifié et essaie d'accéder à login/register
        if (isAuthenticated && isAuthRoute) {
          final user = authState.user;
          // Rediriger selon le rôle
          if (user.role == UserRole.client) {
            return '/home';
          } else if (user.role == UserRole.creator) {
            return '/creator-dashboard';
          } else if (user.role == UserRole.agency) {
            return '/agency-dashboard';
          }
        }
        
        return null; // Pas de redirection nécessaire
      },
      refreshListenable: _GoRouterRefreshStream(authBloc.stream),
      routes: [
        // Auth
        GoRoute(
          path: '/login',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const LoginScreen(),
          ),
        ),
        GoRoute(
          path: '/register',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const RegisterScreen(),
          ),
        ),

        // Mobile routes
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/creator/:creatorId',
          pageBuilder: (context, state) {
            final creatorId = state.pathParameters['creatorId']!;
            return NoTransitionPage(
              key: state.pageKey,
              child: CreatorProfileScreen(creatorId: creatorId),
            );
          },
        ),
        GoRoute(
          path: '/content/:contentId',
          pageBuilder: (context, state) {
            final contentId = state.pathParameters['contentId']!;
            return NoTransitionPage(
              key: state.pageKey,
              child: ContentViewerScreen(contentId: contentId),
            );
          },
        ),

        // Desktop - Creator Dashboard
        GoRoute(
          path: '/creator-dashboard',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const CreatorDashboardScreen(),
          ),
          routes: [
            GoRoute(
              path: 'analytics',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const CreatorAnalyticsScreen(),
              ),
            ),
            GoRoute(
              path: 'content',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const ContentManagementScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'create',
                  pageBuilder: (context, state) => NoTransitionPage(
                    key: state.pageKey,
                    child: const CreatePostScreen(),
                  ),
                ),
              ],
            ),
            GoRoute(
              path: 'monetization',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const MonetizationScreen(),
              ),
            ),
            GoRoute(
              path: 'referrals',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const ReferralManagementScreen(),
              ),
            ),
          ],
        ),

        // Desktop - Agency Dashboard
        GoRoute(
          path: '/agency-dashboard',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const AgencyDashboardScreen(),
          ),
          routes: [
            GoRoute(
              path: 'analytics',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const AgencyAnalyticsScreen(),
              ),
            ),
            GoRoute(
              path: 'monetization',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const AgencyMonetizationScreen(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Helper class pour écouter les changements d'état d'authentification
class _GoRouterRefreshStream extends ChangeNotifier {
  _GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) {
      notifyListeners();
    });
  }
  
  late final StreamSubscription _subscription;
  
  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
