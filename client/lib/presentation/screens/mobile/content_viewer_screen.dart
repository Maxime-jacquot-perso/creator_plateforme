import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:creator_platform/presentation/bloc/content/content_bloc.dart';
import 'package:creator_platform/core/security/screenshot_protection_service.dart';
import 'package:creator_platform/core/di/injection_container.dart';
import 'package:creator_platform/domain/entities/content_entity.dart';

class ContentViewerScreen extends StatefulWidget {
  final String contentId;
  
  const ContentViewerScreen({
    super.key,
    required this.contentId,
  });
  
  @override
  State<ContentViewerScreen> createState() => _ContentViewerScreenState();
}

class _ContentViewerScreenState extends State<ContentViewerScreen> {
  late ScreenshotProtectionService _screenshotProtection;
  
  @override
  void initState() {
    super.initState();
    _screenshotProtection = getIt<ScreenshotProtectionService>();
    _screenshotProtection.enableProtection();
    
    // Écoute les tentatives de screenshot
    _screenshotProtection.listenForScreenshots(() {
      _onScreenshotDetected();
    });
    
    // Charge le contenu
    context.read<ContentBloc>().add(LoadContent(widget.contentId));
  }
  
  @override
  void dispose() {
    _screenshotProtection.disableProtection();
    super.dispose();
  }
  
  void _onScreenshotDetected() {
    // Affiche un message et floute le contenu
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Les screenshots sont désactivés pour protéger le contenu'),
        backgroundColor: Colors.red,
      ),
    );
    
    // Optionnel: Flouter l'image actuellement affichée
    // (implémentation dépend de la façon dont l'image est affichée)
  }
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContentBloc, ContentState>(
      builder: (context, state) {
        if (state is ContentLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        
        if (state is ContentError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Erreur')),
            body: Center(child: Text(state.message)),
          );
        }
        
        if (state is ContentLoaded) {
          final content = state.content;
          
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: _screenshotProtection.protectWidget(
              Center(
                child: content.type == ContentType.image
                    ? Image.network(content.url)
                    : VideoPlayerWidget(url: content.url),
              ),
            ),
            bottomNavigationBar: _buildBottomBar(content),
          );
        }
        
        return const SizedBox.shrink();
      },
    );
  }
  
  Widget _buildBottomBar(ContentEntity content) {
    return Container(
      color: Colors.black87,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(
              content.isDownloadAuthorized ? Icons.download : Icons.download_outlined,
              color: Colors.white,
            ),
            onPressed: content.allowDownload
                ? () => _requestDownload(content)
                : null,
            tooltip: 'Télécharger',
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () => context.read<ContentBloc>().add(LikeContent(content.id)),
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
  
  void _requestDownload(ContentEntity content) {
    if (!content.isDownloadAuthorized) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Demande de téléchargement'),
          content: const Text(
            'Voulez-vous demander l\'autorisation au créateur pour télécharger ce contenu ?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                context.read<ContentBloc>().add(
                  AuthorizeDownloadRequest(content.id),
                );
                Navigator.pop(context);
              },
              child: const Text('Demander'),
            ),
          ],
        ),
      );
    } else {
      context.read<ContentBloc>().add(DownloadContent(content.id));
    }
  }
}

// Widget pour la lecture vidéo (simplifié)
class VideoPlayerWidget extends StatelessWidget {
  final String url;
  
  const VideoPlayerWidget({super.key, required this.url});
  
  @override
  Widget build(BuildContext context) {
    // TODO: Implémenter avec video_player package
    return const Center(
      child: Text('Lecteur vidéo à implémenter', style: TextStyle(color: Colors.white)),
    );
  }
}

