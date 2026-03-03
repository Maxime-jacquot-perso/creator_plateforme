import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/bloc/creator/creator_bloc.dart';
import 'package:creator_platform/presentation/bloc/content/content_bloc.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';
import 'package:creator_platform/domain/entities/content_entity.dart';
import 'package:creator_platform/core/di/injection_container.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isSearchingCreators = false;

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _performCreatorSearch(String query) {
    if (query.trim().isNotEmpty) {
      context.read<CreatorBloc>().add(SearchCreatorsRequested(query.trim()));
      setState(() {
        _isSearchingCreators = true;
      });
    } else {
      setState(() {
        _isSearchingCreators = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CreatorBloc>(
          create: (context) => getIt<CreatorBloc>(),
        ),
        BlocProvider<ContentBloc>(
          create: (context) => getIt<ContentBloc>()..add(LoadExploreContentRequested()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[800]
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              controller: _searchController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: 'Rechercher des créateurs...',
                hintStyle: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: Colors.grey[500],
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.clear_rounded,
                          size: 18,
                          color: Colors.grey[500],
                        ),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _isSearchingCreators = false;
                          });
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              onChanged: (value) {
                setState(() {});
                _performCreatorSearch(value);
              },
              onSubmitted: _performCreatorSearch,
            ),
          ),
          automaticallyImplyLeading: false,
        ),
        body: _isSearchingCreators
            ? _buildCreatorSearchResults()
            : _buildExploreFeed(),
      ),
    );
  }

  Widget _buildCreatorSearchResults() {
    return BlocBuilder<CreatorBloc, CreatorState>(
      builder: (context, state) {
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
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucun créateur trouvé',
                    style: TextStyle(
                      fontSize: 16,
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
                  size: 64,
                  color: Colors.red[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'Erreur: ${state.message}',
                  style: TextStyle(
                    fontSize: 16,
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
    );
  }

  Widget _buildExploreFeed() {
    return BlocBuilder<ContentBloc, ContentState>(
      builder: (context, state) {
        if (state is ContentLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is ContentListLoaded) {
          if (state.contents.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.explore_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune publication à explorer',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: state.contents.length,
            itemBuilder: (context, index) {
              final content = state.contents[index];
              return _ExploreContentItem(content: content);
            },
          );
        }

        if (state is ContentError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'Erreur: ${state.message}',
                  style: TextStyle(
                    fontSize: 16,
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
        radius: 28,
        backgroundColor: Theme.of(context).colorScheme.primary,
        backgroundImage: creator.avatarUrl != null
            ? NetworkImage(creator.avatarUrl!)
            : null,
        child: creator.avatarUrl == null
            ? Text(
                creator.username.isNotEmpty
                    ? creator.username[0].toUpperCase()
                    : 'C',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              )
            : null,
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              creator.username,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          if (creator.isVerified)
            Icon(
              Icons.verified,
              size: 18,
              color: Theme.of(context).colorScheme.primary,
            ),
        ],
      ),
      subtitle: creator.displayName != null
          ? Text(creator.displayName!)
          : Text(
              '${creator.followerCount} abonnés',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
      onTap: () {
        context.push('/creator/${creator.id}');
      },
    );
  }
}

class _ExploreContentItem extends StatelessWidget {
  final ContentEntity content;

  const _ExploreContentItem({required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header avec infos créateur
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'username',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert, size: 20),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          // Contenu (image/vidéo)
          GestureDetector(
            onTap: () {
              context.push('/content/${content.id}');
            },
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                width: double.infinity,
                color: Colors.grey[300],
                child: content.type == ContentType.video
                    ? Stack(
                        alignment: Alignment.center,
                        children: [
                          if (content.thumbnailUrl != null)
                            Image.network(
                              content.thumbnailUrl!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          const Icon(
                            Icons.play_circle_outline,
                            size: 48,
                            color: Colors.white,
                          ),
                        ],
                      )
                    : content.url.isNotEmpty
                        ? Image.network(
                            content.url,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          )
                        : const Center(
                            child: Icon(Icons.image, size: 48),
                          ),
              ),
            ),
          ),
          // Actions (like, comment, share)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border, size: 24),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.chat_bubble_outline, size: 24),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.send_outlined, size: 24),
                  onPressed: () {},
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.bookmark_border, size: 24),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          // Likes count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '${content.likeCount} j\'aime',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          // Caption
          if (content.caption != null && content.caption!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                    fontSize: 14,
                  ),
                  children: [
                    const TextSpan(
                      text: 'username ',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: content.caption!),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

