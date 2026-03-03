import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/bloc/auth/auth_bloc.dart';
import 'package:creator_platform/domain/entities/user_entity.dart';
import 'package:creator_platform/presentation/widgets/search_bar_widget.dart';

class AppBarWithMenu extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final bool showSearch;
  final bool showMenu;
  final VoidCallback? onSearchPressed;

  const AppBarWithMenu({
    super.key,
    required this.title,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.showSearch = false,
    this.showMenu = false,
    this.onSearchPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final isAuthenticated = authState is AuthAuthenticated;

        return AppBar(
          title: Text(title),
          automaticallyImplyLeading: automaticallyImplyLeading,
          actions: [
            if (isAuthenticated && showSearch) ...[
              Builder(
                builder: (context) {
                  final searchWidget = SearchBarWidget.of(context);
                  return IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: searchWidget?.toggleSearch ?? onSearchPressed,
                    tooltip: 'Rechercher des créateurs',
                  );
                },
              ),
            ],
            if (isAuthenticated && showMenu) ...[
              // Menu burger uniquement si showMenu est true
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openEndDrawer(),
                  tooltip: 'Menu',
                ),
              ),
            ],
            // Actions personnalisées supplémentaires
            ...?actions,
          ],
        );
      },
    );
  }

  /// Méthode statique pour obtenir le drawer à utiliser dans le Scaffold
  static Widget? buildDrawer(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        if (authState is AuthAuthenticated) {
          return _AppBarWithMenuDrawer(user: authState.user);
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _AppBarWithMenuDrawer extends StatelessWidget {
  final UserEntity user;

  const _AppBarWithMenuDrawer({required this.user});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header avec infos utilisateur
            _buildUserHeader(context),
            const Divider(),

            // Menu de navigation selon le rôle
            Expanded(
              child: _buildMenuItems(context),
            ),

            const Divider(),

            // Déconnexion
            _buildLogoutButton(context),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildUserHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  user.username.isNotEmpty
                      ? user.username[0].toUpperCase()
                      : 'U',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.username,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    if (user.displayName != null)
                      Text(
                        user.displayName!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    Text(
                      _getRoleLabel(user.role),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    final menuItems = _getMenuItemsForRole(user.role);

    return ListView.builder(
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final item = menuItems[index];
        return ListTile(
          leading: Icon(item.icon),
          title: Text(item.title),
          onTap: () {
            Navigator.pop(context); // Fermer le drawer
            if (item.route != null) {
              context.go(item.route!);
            }
            if (item.onTap != null) {
              item.onTap!();
            }
          },
        );
      },
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            context.go('/login');
          }
        },
        child: ListTile(
          leading: const Icon(Icons.logout, color: Colors.red),
          title: const Text(
            'Déconnexion',
            style: TextStyle(color: Colors.red),
          ),
          onTap: () {
            Navigator.pop(context); // Fermer le drawer
            _showLogoutDialog(context);
          },
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Déconnexion'),
        content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Fermer le dialog
              context.read<AuthBloc>().add(LogoutRequested());
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Déconnexion'),
          ),
        ],
      ),
    );
  }

  List<MenuItem> _getMenuItemsForRole(UserRole role) {
    switch (role) {
      case UserRole.client:
        return [
          MenuItem(
            icon: Icons.home,
            title: 'Accueil',
            route: '/home',
          ),
          MenuItem(
            icon: Icons.person,
            title: 'Mon profil',
            route: '/profile',
          ),
          MenuItem(
            icon: Icons.favorite,
            title: 'Mes abonnements',
            route: '/subscriptions',
          ),
          MenuItem(
            icon: Icons.shopping_bag,
            title: 'Mes achats',
            route: '/purchases',
          ),
          MenuItem(
            icon: Icons.settings,
            title: 'Paramètres',
            route: '/settings',
          ),
        ];

      case UserRole.creator:
        return [
          MenuItem(
            icon: Icons.dashboard,
            title: 'Dashboard',
            route: '/creator-dashboard',
          ),
          MenuItem(
            icon: Icons.analytics,
            title: 'Analytics',
            route: '/creator-dashboard/analytics',
          ),
          MenuItem(
            icon: Icons.photo_library,
            title: 'Mon contenu',
            route: '/creator-dashboard/content',
          ),
          MenuItem(
            icon: Icons.payments,
            title: 'Monétisation',
            route: '/creator-dashboard/monetization',
          ),
          MenuItem(
            icon: Icons.people,
            title: 'Parrainage',
            route: '/creator-dashboard/referrals',
          ),
          MenuItem(
            icon: Icons.settings,
            title: 'Paramètres',
            route: '/settings',
          ),
        ];

      case UserRole.agency:
        return [
          MenuItem(
            icon: Icons.dashboard,
            title: 'Dashboard',
            route: '/agency-dashboard',
          ),
          MenuItem(
            icon: Icons.analytics,
            title: 'Analytics',
            route: '/agency-dashboard/analytics',
          ),
          MenuItem(
            icon: Icons.group,
            title: 'Mes créateurs',
            route: '/agency-dashboard/creators',
          ),
          MenuItem(
            icon: Icons.payments,
            title: 'Monétisation',
            route: '/agency-dashboard/monetization',
          ),
          MenuItem(
            icon: Icons.settings,
            title: 'Paramètres',
            route: '/settings',
          ),
        ];
    }
  }

  String _getRoleLabel(UserRole role) {
    switch (role) {
      case UserRole.client:
        return 'Client';
      case UserRole.creator:
        return 'Créateur';
      case UserRole.agency:
        return 'Agence';
    }
  }
}

class MenuItem {
  final IconData icon;
  final String title;
  final String? route;
  final VoidCallback? onTap;

  MenuItem({
    required this.icon,
    required this.title,
    this.route,
    this.onTap,
  });
}
