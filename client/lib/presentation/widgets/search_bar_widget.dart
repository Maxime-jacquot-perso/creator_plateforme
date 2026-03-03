import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/bloc/creator/creator_bloc.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';
import 'package:creator_platform/core/di/injection_container.dart';

class SearchBarWidget extends StatefulWidget {
  final Widget? child;
  final ValueChanged<bool>? onSearchStateChanged;

  const SearchBarWidget({
    super.key,
    this.child,
    this.onSearchStateChanged,
  });

  static _SearchBarWidgetState? of(BuildContext context) {
    return context.findAncestorStateOfType<_SearchBarWidgetState>();
  }

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isSearching = false;

  bool get isSearching => _isSearching;

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (_isSearching) {
        _focusNode.requestFocus();
      } else {
        _searchController.clear();
        _focusNode.unfocus();
      }
    });
    widget.onSearchStateChanged?.call(_isSearching);
  }

  void toggleSearch() => _toggleSearch();

  void _performSearch(String query) {
    if (query.trim().isNotEmpty) {
      context.read<CreatorBloc>().add(SearchCreatorsRequested(query.trim()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CreatorBloc>(),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -0.1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: _isSearching
            ? Column(
                key: const ValueKey('search'),
                children: [
                  // Barre de recherche améliorée
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.grey[800]
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.3),
                                width: 1.5,
                              ),
                            ),
                            child: TextField(
                              controller: _searchController,
                              focusNode: _focusNode,
                              autofocus: true,
                              style: const TextStyle(fontSize: 16),
                              decoration: InputDecoration(
                                hintText: 'Rechercher des créateurs...',
                                hintStyle: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 16,
                                ),
                                prefixIcon: Icon(
                                  Icons.search_rounded,
                                  size: 24,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                suffixIcon: _searchController.text.isNotEmpty
                                    ? IconButton(
                                        icon: Icon(
                                          Icons.clear_rounded,
                                          size: 20,
                                          color: Colors.grey[600],
                                        ),
                                        onPressed: () {
                                          _searchController.clear();
                                          setState(() {});
                                        },
                                      )
                                    : null,
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                              ),
                              onSubmitted: _performSearch,
                              onChanged: (value) {
                                setState(() {});
                                if (value.trim().isNotEmpty) {
                                  _performSearch(value);
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: _toggleSearch,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                          ),
                          child: const Text(
                            'Annuler',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Résultats de recherche
                  Expanded(
                    child: BlocBuilder<CreatorBloc, CreatorState>(
                      builder: (context, state) {
                        if (_searchController.text.trim().isEmpty) {
                          return const Center(
                            child: Text(
                              'Tapez pour rechercher des créateurs',
                              style:
                                  TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          );
                        }

                        if (state is CreatorLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is CreatorSearchResults) {
                          if (state.creators.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 48,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Aucun créateur trouvé',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: const EdgeInsets.all(8),
                            itemCount: state.creators.length,
                            itemBuilder: (context, index) {
                              final creator = state.creators[index];
                              return _CreatorSearchItem(creator: creator);
                            },
                          );
                        }

                        if (state is CreatorError) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  size: 48,
                                  color: Colors.red[300],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Erreur: ${state.message}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.red[600],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        }

                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ],
              )
            : widget.child ?? const SizedBox.shrink(),
      ),
    );
  }
}

class _CreatorSearchItem extends StatelessWidget {
  final CreatorEntity creator;

  const _CreatorSearchItem({required this.creator});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: Theme.of(context).colorScheme.primary,
        backgroundImage:
            creator.avatarUrl != null ? NetworkImage(creator.avatarUrl!) : null,
        child: creator.avatarUrl == null
            ? Text(
                creator.username.isNotEmpty
                    ? creator.username[0].toUpperCase()
                    : 'C',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              )
            : null,
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              creator.username,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          if (creator.isVerified)
            Icon(
              Icons.verified,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
        ],
      ),
      subtitle: creator.displayName != null
          ? Text(creator.displayName!)
          : Text(
              '${creator.followerCount} abonnés',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
      onTap: () {
        context.push('/creator/${creator.id}');
      },
    );
  }
}
