# Documentation du Routing avec GoRouter

Ce document explique comment fonctionne le système de routing dans l'application Creator Platform, basé sur **GoRouter** (version ^12.1.3).

## Table des matières

1. [Vue d'ensemble](#vue-densemble)
2. [Configuration](#configuration)
3. [Structure des routes](#structure-des-routes)
4. [Authentification et redirections](#authentification-et-redirections)
5. [Navigation](#navigation)
6. [Ajouter de nouvelles routes](#ajouter-de-nouvelles-routes)
7. [Exemples pratiques](#exemples-pratiques)

---

## Vue d'ensemble

**GoRouter** est la bibliothèque officielle de navigation pour Flutter, recommandée par l'équipe Flutter. Elle offre :

- **Routing déclaratif** : Les routes sont définies dans une configuration centralisée
- **Deep linking** : Support natif des URLs pour web et mobile
- **Guards de navigation** : Contrôle d'accès basé sur l'authentification
- **Nested routes** : Organisation hiérarchique des routes
- **Type-safe** : Paramètres d'URL typés et vérifiés

### Pourquoi GoRouter ?

- Maintenu par l'équipe Flutter
- Intégration native avec `MaterialApp.router`
- Support complet du web (URLs dans la barre d'adresse)
- Excellent pour les applications multi-plateforme (mobile, web, desktop)

---

## Configuration

Le router est configuré dans `lib/core/router/app_router.dart` via la classe `AppRouter`.

**Transitions de page** : Les transitions entre pages sont désactivées (utilisation de `NoTransitionPage`) pour une navigation instantanée, particulièrement adaptée aux applications desktop où les transitions de glissage ne sont pas agréables.

### Initialisation dans main.dart

```dart
class _CreatorPlatformAppState extends State<CreatorPlatformApp> {
  late final AuthBloc _authBloc;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
    _router = AppRouter.createRouter(_authBloc); // Création du router

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _authBloc.add(CheckAuthStatus());
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router, // Passage du router à MaterialApp
      // ...
    );
  }
}
```

### Paramètres principaux de GoRouter

```dart
GoRouter(
  initialLocation: '/login',           // Route de démarrage
  redirect: (context, state) { ... },  // Logique de redirection globale
  refreshListenable: ...,              // Écoute des changements d'auth
  routes: [ ... ],                     // Définition des routes
)
```

---

## Structure des routes

### Routes d'authentification

```dart
GoRoute(
  path: '/login',
  builder: (context, state) => const LoginScreen(),
),
GoRoute(
  path: '/register',
  builder: (context, state) => const RegisterScreen(),
),
```

- **Routes publiques** : Accessibles sans authentification
- **Pas de nested routes** : Routes simples de niveau racine

### Routes mobile (Client)

```dart
GoRoute(
  path: '/home',
  builder: (context, state) => const HomeScreen(),
),
GoRoute(
  path: '/creator/:creatorId',  // Route avec paramètre
  builder: (context, state) {
    final creatorId = state.pathParameters['creatorId']!;
    return CreatorProfileScreen(creatorId: creatorId);
  },
),
GoRoute(
  path: '/content/:contentId',
  builder: (context, state) {
    final contentId = state.pathParameters['contentId']!;
    return ContentViewerScreen(contentId: contentId);
  },
),
```

**Paramètres d'URL** :
- Syntaxe : `:nomParametre`
- Extraction : `state.pathParameters['nomParametre']`
- Exemple : `/creator/abc123` → `creatorId = "abc123"`

### Routes desktop - Dashboard Créateur

```dart
GoRoute(
  path: '/creator-dashboard',
  builder: (context, state) => const CreatorDashboardScreen(),
  routes: [  // Nested routes (sous-routes)
    GoRoute(
      path: 'analytics',  // Pas de "/" au début
      builder: (context, state) => const CreatorAnalyticsScreen(),
    ),
    GoRoute(
      path: 'content',
      builder: (context, state) => const ContentManagementScreen(),
    ),
    GoRoute(
      path: 'monetization',
      builder: (context, state) => const MonetizationScreen(),
    ),
    GoRoute(
      path: 'referrals',
      builder: (context, state) => const ReferralManagementScreen(),
    ),
  ],
),
```

**URLs générées** :
- `/creator-dashboard` → Dashboard principal
- `/creator-dashboard/analytics` → Page d'analytics
- `/creator-dashboard/content` → Gestion de contenu
- `/creator-dashboard/monetization` → Monétisation
- `/creator-dashboard/referrals` → Parrainage

### Routes desktop - Dashboard Agence

```dart
GoRoute(
  path: '/agency-dashboard',
  builder: (context, state) => const AgencyDashboardScreen(),
  routes: [
    GoRoute(
      path: 'analytics',
      builder: (context, state) => const AgencyAnalyticsScreen(),
    ),
    GoRoute(
      path: 'monetization',
      builder: (context, state) => const AgencyMonetizationScreen(),
    ),
  ],
),
```

---

## Authentification et redirections

### Logique de redirection globale

Le `redirect` callback s'exécute **avant chaque navigation** pour contrôler l'accès aux routes :

```dart
redirect: (context, state) {
  final authState = authBloc.state;
  final isAuthenticated = authState is AuthAuthenticated;
  final isAuthRoute = state.matchedLocation == '/login' ||
                      state.matchedLocation == '/register';

  // Cas 1 : Non authentifié + route protégée → Rediriger vers /login
  if (!isAuthenticated && !isAuthRoute) {
    return '/login';
  }

  // Cas 2 : Authentifié + route d'auth → Rediriger selon le rôle
  if (isAuthenticated && isAuthRoute) {
    final user = authState.user;

    if (user.role == UserRole.client) {
      return '/home';
    } else if (user.role == UserRole.creator) {
      return '/creator-dashboard';
    } else if (user.role == UserRole.agency) {
      return '/agency-dashboard';
    }
  }

  // Cas 3 : Pas de redirection nécessaire
  return null;
},
```

**Explication** :

1. **Protection des routes** : Un utilisateur non authentifié ne peut pas accéder aux routes protégées
2. **Redirection basée sur le rôle** : Après login, chaque rôle est redirigé vers son interface
3. **Null = pas de redirection** : Si les conditions ne sont pas remplies, la navigation continue normalement

### Actualisation automatique avec AuthBloc

```dart
refreshListenable: _GoRouterRefreshStream(authBloc.stream),
```

- **Écoute les changements d'état** : Quand `AuthBloc` émet un nouvel état, le router recalcule les redirections
- **Réactivité** : Si l'utilisateur se déconnecte, il est automatiquement redirigé vers `/login`

#### Implémentation de _GoRouterRefreshStream

```dart
class _GoRouterRefreshStream extends ChangeNotifier {
  _GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) {
      notifyListeners(); // Notifie GoRouter de recalculer les redirections
    });
  }

  late final StreamSubscription _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
```

**Comment ça fonctionne** :
1. `AuthBloc.stream` émet un événement (ex: `AuthAuthenticated`, `AuthUnauthenticated`)
2. `_GoRouterRefreshStream` reçoit l'événement et appelle `notifyListeners()`
3. GoRouter réévalue le callback `redirect`
4. Si nécessaire, l'utilisateur est redirigé

---

## Navigation

### Méthodes de navigation

GoRouter fournit plusieurs méthodes via `context.go()` et `context.push()` :

#### 1. context.go()

**Remplace** l'historique de navigation (comme un `pushReplacement`).

```dart
import 'package:go_router/go_router.dart';

// Navigation simple
context.go('/home');

// Navigation avec paramètres
context.go('/creator/abc123');

// Navigation vers une nested route
context.go('/creator-dashboard/analytics');
```

**Quand utiliser** :
- Après une authentification réussie
- Changement de section principale de l'app
- Quand on ne veut pas revenir en arrière (ex: logout → login)

#### 2. context.push()

**Ajoute** une route à la pile de navigation (comme un `push` classique).

```dart
// Navigation avec possibilité de revenir en arrière
context.push('/creator/abc123');

// Avec await pour récupérer un résultat
final result = await context.push('/content/xyz789');
if (result != null) {
  // Traiter le résultat
}
```

**Quand utiliser** :
- Navigation vers une page de détail
- Quand on veut permettre le retour en arrière
- Modal/Dialog pattern

#### 3. context.pop()

Retour en arrière dans la pile de navigation.

```dart
// Retour simple
context.pop();

// Retour avec résultat
context.pop(result);
```

### Exemples concrets dans le code

#### Dans login_page.dart

```dart
BlocListener<AuthBloc, AuthState>(
  listener: (context, state) {
    if (state is AuthAuthenticated) {
      // Redirection selon le rôle après login
      if (state.user.role == UserRole.client) {
        context.go('/home');  // Remplace l'historique
      } else if (state.user.role == UserRole.creator) {
        context.go('/creator-dashboard');
      } else if (state.user.role == UserRole.agency) {
        context.go('/agency-dashboard');
      }
    }
  },
  child: // ...
)
```

#### Accéder à la route actuelle

```dart
final currentLocation = GoRouterState.of(context).uri.path;
print(currentLocation); // Ex: "/creator-dashboard/analytics"
```

#### Récupérer des paramètres

```dart
final creatorId = GoRouterState.of(context).pathParameters['creatorId'];
```

---

## Ajouter de nouvelles routes

### Étapes pour ajouter une route

1. **Créer le screen** dans `lib/presentation/screens/`
2. **Importer le screen** dans `app_router.dart`
3. **Ajouter la route** dans la liste `routes`

### Exemple : Ajouter une page de settings

#### 1. Créer le screen

```dart
// lib/presentation/screens/mobile/settings_screen.dart
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: const Center(child: Text('Settings')),
    );
  }
}
```

#### 2. Importer dans app_router.dart

```dart
import 'package:creator_platform/presentation/screens/mobile/settings_screen.dart';
```

#### 3. Ajouter la route

```dart
GoRoute(
  path: '/settings',
  pageBuilder: (context, state) => NoTransitionPage(
    key: state.pageKey,
    child: const SettingsScreen(),
  ),
),
```

### Exemple : Ajouter une nested route au dashboard créateur

```dart
GoRoute(
  path: '/creator-dashboard',
  pageBuilder: (context, state) => NoTransitionPage(
    key: state.pageKey,
    child: const CreatorDashboardScreen(),
  ),
  routes: [
    // ... routes existantes
    GoRoute(
      path: 'settings',  // Pas de "/" au début
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: const CreatorSettingsScreen(),
      ),
    ),
  ],
),
```

URL générée : `/creator-dashboard/settings`

### Exemple : Route avec paramètres multiples

```dart
GoRoute(
  path: '/creator/:creatorId/album/:albumId',
  pageBuilder: (context, state) {
    final creatorId = state.pathParameters['creatorId']!;
    final albumId = state.pathParameters['albumId']!;
    return NoTransitionPage(
      key: state.pageKey,
      child: AlbumScreen(
        creatorId: creatorId,
        albumId: albumId,
      ),
    );
  },
),
```

Navigation : `context.go('/creator/abc123/album/xyz789')`

### Exemple : Route avec query parameters

```dart
GoRoute(
  path: '/search',
  pageBuilder: (context, state) {
    final query = state.uri.queryParameters['q'] ?? '';
    final filter = state.uri.queryParameters['filter'] ?? 'all';
    return NoTransitionPage(
      key: state.pageKey,
      child: SearchScreen(query: query, filter: filter),
    );
  },
),
```

Navigation : `context.go('/search?q=test&filter=images')`

---

## Transitions de page

Par défaut, cette application utilise **aucune transition** entre les pages pour une navigation instantanée, particulièrement adaptée aux applications desktop.

### Configuration actuelle

Toutes les routes utilisent `NoTransitionPage` au lieu du `builder` classique :

```dart
GoRoute(
  path: '/creator-dashboard',
  pageBuilder: (context, state) => NoTransitionPage(
    key: state.pageKey,
    child: const CreatorDashboardScreen(),
  ),
),
```

**Avantages** :
- Navigation instantanée et réactive
- Pas de distraction visuelle lors des changements de page
- Meilleure expérience sur desktop (macOS, Windows, Web)
- Réduit la sensation de lourdeur dans l'interface

### Personnaliser les transitions (si besoin)

Si vous souhaitez ajouter des transitions pour certaines routes (par exemple sur mobile), vous pouvez utiliser `CustomTransitionPage` :

#### Fade transition (fondu)

```dart
GoRoute(
  path: '/profile',
  pageBuilder: (context, state) => CustomTransitionPage(
    key: state.pageKey,
    child: const ProfileScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 200),
  ),
),
```

#### Slide transition (glissement)

```dart
GoRoute(
  path: '/settings',
  pageBuilder: (context, state) => CustomTransitionPage(
    key: state.pageKey,
    child: const SettingsScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeInOut;

      var tween = Tween(begin: begin, end: end).chain(
        CurveTween(curve: curve),
      );

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 300),
  ),
),
```

#### Transitions conditionnelles (mobile vs desktop)

```dart
GoRoute(
  path: '/profile',
  pageBuilder: (context, state) {
    // Détection de la plateforme
    final isMobile = Theme.of(context).platform == TargetPlatform.iOS ||
                     Theme.of(context).platform == TargetPlatform.android;

    if (isMobile) {
      // Transition de glissement sur mobile
      return CustomTransitionPage(
        key: state.pageKey,
        child: const ProfileScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
      );
    } else {
      // Pas de transition sur desktop
      return NoTransitionPage(
        key: state.pageKey,
        child: const ProfileScreen(),
      );
    }
  },
),
```

### Transitions disponibles dans Flutter

- **FadeTransition** : Fondu (opacité)
- **SlideTransition** : Glissement (position)
- **ScaleTransition** : Zoom (taille)
- **RotationTransition** : Rotation
- **Combinations** : Combiner plusieurs transitions

---

## Exemples pratiques

### Scénario 1 : Navigation après login

```dart
// Dans un bouton de connexion
ElevatedButton(
  onPressed: () {
    context.read<AuthBloc>().add(
      LoginRequested(email, password),
    );
  },
  child: const Text('Se connecter'),
)

// Dans le BlocListener
BlocListener<AuthBloc, AuthState>(
  listener: (context, state) {
    if (state is AuthAuthenticated) {
      // GoRouter + redirect() va automatiquement rediriger selon le rôle
      // Pas besoin de faire context.go() ici si on utilise redirect()

      // MAIS on peut aussi le faire manuellement :
      if (state.user.role == UserRole.client) {
        context.go('/home');
      } else if (state.user.role == UserRole.creator) {
        context.go('/creator-dashboard');
      }
    }
  },
  child: // ...
)
```

### Scénario 2 : Navigation entre sections du dashboard

```dart
// Dans CreatorDashboardScreen, menu latéral
ListTile(
  title: const Text('Analytics'),
  onTap: () => context.go('/creator-dashboard/analytics'),
),
ListTile(
  title: const Text('Contenu'),
  onTap: () => context.go('/creator-dashboard/content'),
),
ListTile(
  title: const Text('Monétisation'),
  onTap: () => context.go('/creator-dashboard/monetization'),
),
```

### Scénario 3 : Afficher le profil d'un créateur

```dart
// Dans une liste de créateurs
GestureDetector(
  onTap: () => context.push('/creator/${creator.id}'),
  child: CreatorCard(creator: creator),
)

// Ou avec go() si on veut remplacer l'historique
onTap: () => context.go('/creator/${creator.id}'),
```

### Scénario 4 : Revenir en arrière

```dart
// Dans un AppBar
AppBar(
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => context.pop(),
  ),
  title: const Text('Profil du créateur'),
)
```

### Scénario 5 : Navigation conditionnelle

```dart
void navigateBasedOnSubscription(BuildContext context, Creator creator) {
  if (creator.isSubscribed) {
    context.go('/creator/${creator.id}/content');
  } else {
    context.go('/creator/${creator.id}'); // Page de profil avec bouton subscribe
  }
}
```

### Scénario 6 : Deep linking (ouverture depuis une URL externe)

Si un utilisateur clique sur un lien `https://monapp.com/creator/abc123` :

1. GoRouter analyse l'URL
2. Correspond à la route `/creator/:creatorId`
3. Exécute le callback `redirect` pour vérifier l'authentification
4. Si authentifié : affiche `CreatorProfileScreen(creatorId: 'abc123')`
5. Sinon : redirige vers `/login`

---

## Résumé des concepts clés

| Concept | Description |
|---------|-------------|
| **Route déclarative** | Les routes sont définies dans une configuration centralisée |
| **redirect** | Callback global pour contrôler l'accès aux routes |
| **refreshListenable** | Écoute les changements d'état (AuthBloc) pour recalculer les redirections |
| **Nested routes** | Routes hiérarchiques (ex: `/dashboard/analytics`) |
| **Path parameters** | Paramètres dynamiques dans l'URL (ex: `:creatorId`) |
| **context.go()** | Remplace l'historique de navigation |
| **context.push()** | Ajoute à la pile de navigation |
| **context.pop()** | Retour en arrière |

---

## Ressources

- [Documentation officielle GoRouter](https://pub.dev/packages/go_router)
- [Flutter Navigation Guide](https://docs.flutter.dev/development/ui/navigation)
- [GoRouter Deep Linking](https://pub.dev/documentation/go_router/latest/topics/Deep%20linking-topic.html)

---

## Notes importantes

1. **Toujours utiliser `context.go()` ou `context.push()`** au lieu de `Navigator.push()` pour bénéficier du routing déclaratif
2. **Les nested routes ne commencent pas par `/`** (ex: `'analytics'` et non `'/analytics'`)
3. **Le callback `redirect` s'exécute à chaque navigation**, il doit être performant
4. **`refreshListenable` permet la réactivité** : quand l'état d'auth change, les redirections sont recalculées automatiquement
5. **Les routes sont typées** : Les paramètres manquants provoquent des erreurs à la compilation
