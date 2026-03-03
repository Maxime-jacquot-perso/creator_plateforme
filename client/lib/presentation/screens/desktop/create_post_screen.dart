import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import 'dart:io';
import 'package:creator_platform/domain/entities/media_item_entity.dart';

/// Modèle pour un média en cours d'upload
class UploadingMedia {
  final String id;
  final File file;
  final String fileName;
  final MediaType type;
  int order;
  MediaAccessType accessType;
  double? price;

  UploadingMedia({
    required this.id,
    required this.file,
    required this.fileName,
    required this.type,
    required this.order,
    this.accessType = MediaAccessType.free,
    this.price,
  });
}

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _captionController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _tagsController = TextEditingController();

  final List<UploadingMedia> _medias = [];
  AccessTemplate _selectedTemplate = AccessTemplate.firstFreeRestSubscription;
  bool _allowDownload = false;
  bool _isUploading = false;
  double _uploadProgress = 0.0;

  @override
  void dispose() {
    _captionController.dispose();
    _descriptionController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  Future<void> _pickFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4', 'mov', 'avi'],
        allowMultiple: true,
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          for (final platformFile in result.files) {
            final file = File(platformFile.path!);
            final fileName = platformFile.name;
            final extension = fileName.split('.').last.toLowerCase();

            MediaType type;
            if (['jpg', 'jpeg', 'png'].contains(extension)) {
              type = MediaType.image;
            } else if (['mp4', 'mov', 'avi'].contains(extension)) {
              type = MediaType.video;
            } else {
              continue;
            }

            _medias.add(UploadingMedia(
              id: DateTime.now().millisecondsSinceEpoch.toString() +
                  _medias.length.toString(),
              file: file,
              fileName: fileName,
              type: type,
              order: _medias.length,
            ));
          }

          // Appliquer le template après ajout
          _applyTemplate(_selectedTemplate);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de la sélection: $e')),
        );
      }
    }
  }

  void _applyTemplate(AccessTemplate template) {
    setState(() {
      _selectedTemplate = template;

      switch (template) {
        case AccessTemplate.allFree:
          for (var media in _medias) {
            media.accessType = MediaAccessType.free;
            media.price = null;
          }
          break;

        case AccessTemplate.allSubscription:
          for (var media in _medias) {
            media.accessType = MediaAccessType.subscription;
            media.price = null;
          }
          break;

        case AccessTemplate.allPayPerView:
          for (var media in _medias) {
            media.accessType = MediaAccessType.payPerView;
            media.price = media.price ?? 9.99;
          }
          break;

        case AccessTemplate.firstFreeRestSubscription:
          for (int i = 0; i < _medias.length; i++) {
            if (i == 0) {
              _medias[i].accessType = MediaAccessType.free;
              _medias[i].price = null;
            } else {
              _medias[i].accessType = MediaAccessType.subscription;
              _medias[i].price = null;
            }
          }
          break;

        case AccessTemplate.firstTwoFreeRestSubscription:
          for (int i = 0; i < _medias.length; i++) {
            if (i < 2) {
              _medias[i].accessType = MediaAccessType.free;
              _medias[i].price = null;
            } else {
              _medias[i].accessType = MediaAccessType.subscription;
              _medias[i].price = null;
            }
          }
          break;

        case AccessTemplate.firstFreeRestPayPerView:
          for (int i = 0; i < _medias.length; i++) {
            if (i == 0) {
              _medias[i].accessType = MediaAccessType.free;
              _medias[i].price = null;
            } else {
              _medias[i].accessType = MediaAccessType.payPerView;
              _medias[i].price = _medias[i].price ?? 9.99;
            }
          }
          break;

        case AccessTemplate.custom:
          // Ne rien faire, l'utilisateur configure manuellement
          break;
      }
    });
  }

  void _removeMedia(String id) {
    setState(() {
      _medias.removeWhere((m) => m.id == id);
      // Réorganiser les ordres
      for (int i = 0; i < _medias.length; i++) {
        _medias[i].order = i;
      }
    });
  }

  void _reorderMedia(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final media = _medias.removeAt(oldIndex);
      _medias.insert(newIndex, media);
      // Réorganiser les ordres
      for (int i = 0; i < _medias.length; i++) {
        _medias[i].order = i;
      }
    });
  }

  Future<void> _publishPost() async {
    if (!_formKey.currentState!.validate()) return;

    if (_medias.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ajoutez au moins un média')),
      );
      return;
    }

    // Valider que les médias payants ont un prix
    for (final media in _medias) {
      if (media.accessType == MediaAccessType.payPerView &&
          (media.price == null || media.price! <= 0)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text('Le média "${media.fileName}" nécessite un prix valide'),
          ),
        );
        return;
      }
    }

    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
    });

    try {
      // Simulation de l'upload
      for (int i = 0; i <= 100; i += 5) {
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) {
          setState(() {
            _uploadProgress = i / 100;
          });
        }
      }

      // TODO: Implémenter l'upload réel
      // 1. Upload des médias vers S3/R2
      // 2. Génération des thumbnails
      // 3. Création du post via API
      // 4. Création des MediaItems via API

      if (mounted) {
        context.go('/creator-dashboard/content');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Post publié avec succès !'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Créer un post',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/creator-dashboard/content'),
        ),
        actions: [
          if (_isUploading)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        value: _uploadProgress,
                        strokeWidth: 3,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${(_uploadProgress * 100).toInt()}%',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton.icon(
                onPressed: _publishPost,
                icon: const Icon(Icons.publish),
                label: const Text(
                  'Publier',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
      body: Container(
        color: Theme.of(context).colorScheme.surfaceVariant,
        child: Form(
          key: _formKey,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Zone principale (gauche)
              Expanded(
                flex: 2,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Zone d'upload
                      _buildUploadZone(),
                      const SizedBox(height: 32),

                      // Liste des médias
                      if (_medias.isNotEmpty) ...[
                        _buildMediaList(),
                        const SizedBox(height: 32),
                      ],

                      // Informations du post
                      _buildPostInfoSection(),
                    ],
                  ),
                ),
              ),

              // Panneau de configuration (droite)
              Container(
                width: 400,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  border: Border(
                    left: BorderSide(color: Colors.grey[300]!),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildTemplateSection(),
                      const SizedBox(height: 24),
                      _buildDownloadSection(),
                      const SizedBox(height: 24),
                      _buildSummarySection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadZone() {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.blue[600]!,
          width: 2,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(12),
        color: Colors.blue[50],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isUploading ? null : _pickFiles,
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  size: 64,
                  color: Colors.blue[700],
                ),
                const SizedBox(height: 16),
                Text(
                  'Cliquez pour ajouter des photos/vidéos',
                  style: TextStyle(
                    color: Colors.blue[900],
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Sélection multiple possible',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'JPG, PNG, MP4, MOV, AVI',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMediaList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Médias (${_medias.length})',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            ElevatedButton.icon(
              onPressed: _isUploading ? null : _pickFiles,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue[200]!),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue[700], size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Glissez-déposez pour réorganiser',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.blue[900],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          onReorder: _reorderMedia,
          itemCount: _medias.length,
          itemBuilder: (context, index) {
            final media = _medias[index];
            return _buildMediaCard(media, index, key: ValueKey(media.id));
          },
        ),
      ],
    );
  }

  Widget _buildMediaCard(UploadingMedia media, int index, {required Key key}) {
    // Couleurs selon le type d'accès
    Color accessColor;
    IconData accessIcon;
    String accessLabel;

    switch (media.accessType) {
      case MediaAccessType.free:
        accessColor = Colors.green;
        accessIcon = Icons.public;
        accessLabel = 'GRATUIT';
        break;
      case MediaAccessType.subscription:
        accessColor = Colors.orange;
        accessIcon = Icons.star;
        accessLabel = 'ABONNÉ';
        break;
      case MediaAccessType.payPerView:
        accessColor = Colors.red;
        accessIcon = Icons.lock;
        accessLabel = 'PAYANT';
        break;
    }

    return Card(
      key: key,
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: accessColor, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icône drag handle
            Icon(Icons.drag_indicator, color: Colors.grey[400], size: 24),
            const SizedBox(width: 16),

            // Preview
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: accessColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: accessColor, width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    media.type == MediaType.image
                        ? Icons.image
                        : Icons.video_library,
                    size: 40,
                    color: accessColor,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: accessColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      media.type == MediaType.image ? 'IMG' : 'VID',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),

            // Infos et configuration
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header avec numéro et badge d'accès
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '#${index + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: accessColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(accessIcon, size: 14, color: Colors.white),
                            const SizedBox(width: 4),
                            Text(
                              accessLabel,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Nom du fichier
                  Text(
                    media.fileName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),

                  // Type d'accès et prix
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: DropdownButtonFormField<MediaAccessType>(
                          value: media.accessType,
                          decoration: const InputDecoration(
                            labelText: 'Accès',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: MediaAccessType.free,
                              child: Row(
                                children: [
                                  Icon(Icons.public,
                                      size: 20, color: Colors.green),
                                  SizedBox(width: 12),
                                  Text(
                                    'Gratuit',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DropdownMenuItem(
                              value: MediaAccessType.subscription,
                              child: Row(
                                children: [
                                  Icon(Icons.star,
                                      size: 20, color: Colors.orange),
                                  SizedBox(width: 12),
                                  Text(
                                    'Abonné',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DropdownMenuItem(
                              value: MediaAccessType.payPerView,
                              child: Row(
                                children: [
                                  Icon(Icons.lock, size: 20, color: Colors.red),
                                  SizedBox(width: 12),
                                  Text(
                                    'Payant',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          onChanged: _isUploading
                              ? null
                              : (value) {
                                  setState(() {
                                    media.accessType = value!;
                                    if (value != MediaAccessType.payPerView) {
                                      media.price = null;
                                    } else if (media.price == null) {
                                      media.price = 9.99;
                                    }
                                    _selectedTemplate = AccessTemplate.custom;
                                  });
                                },
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Prix si payant
                      if (media.accessType == MediaAccessType.payPerView)
                        Expanded(
                          child: TextFormField(
                            key: ValueKey('price_${media.id}'),
                            initialValue:
                                media.price?.toStringAsFixed(2) ?? '9.99',
                            decoration: const InputDecoration(
                              labelText: 'Prix',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              prefixIcon: Icon(Icons.euro, size: 18),
                              suffixText: '€',
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,2}'),
                              ),
                            ],
                            onChanged: (value) {
                              final price = double.tryParse(value);
                              if (price != null) {
                                media.price = price;
                              }
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // Bouton supprimer
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: _isUploading ? null : () => _removeMedia(media.id),
              tooltip: 'Supprimer',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Informations du post',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        // Caption
        TextFormField(
          controller: _captionController,
          decoration: const InputDecoration(
            labelText: 'Titre / Caption *',
            hintText: 'Un titre accrocheur pour votre post',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.title),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Le titre est obligatoire';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Description
        TextFormField(
          controller: _descriptionController,
          decoration: const InputDecoration(
            labelText: 'Description',
            hintText: 'Décrivez votre contenu...',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.description),
            alignLabelWithHint: true,
          ),
          maxLines: 4,
        ),
        const SizedBox(height: 16),

        // Tags
        TextFormField(
          controller: _tagsController,
          decoration: const InputDecoration(
            labelText: 'Tags',
            hintText: 'fashion, lifestyle, travel (séparés par des virgules)',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.tag),
          ),
        ),
      ],
    );
  }

  Widget _buildTemplateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Templates de configuration',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Appliquez rapidement un modèle d\'accès',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 16),
        ...AccessTemplate.values.map((template) {
          final isSelected = _selectedTemplate == template;
          IconData icon;
          Color color;

          switch (template) {
            case AccessTemplate.allFree:
              icon = Icons.public;
              color = Colors.green;
              break;
            case AccessTemplate.allSubscription:
              icon = Icons.star;
              color = Colors.orange;
              break;
            case AccessTemplate.allPayPerView:
              icon = Icons.lock;
              color = Colors.red;
              break;
            case AccessTemplate.firstFreeRestSubscription:
              icon = Icons.preview;
              color = Colors.blue;
              break;
            case AccessTemplate.firstTwoFreeRestSubscription:
              icon = Icons.looks_two;
              color = Colors.indigo;
              break;
            case AccessTemplate.firstFreeRestPayPerView:
              icon = Icons.shopping_bag;
              color = Colors.purple;
              break;
            case AccessTemplate.custom:
              icon = Icons.tune;
              color = Colors.grey;
              break;
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              selected: isSelected,
              selectedTileColor: color.withOpacity(0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: isSelected ? color : Colors.grey[300]!,
                  width: isSelected ? 2 : 1,
                ),
              ),
              leading: Icon(icon, color: color, size: 24),
              title: Text(
                template.displayName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                template.description,
                style: const TextStyle(fontSize: 12),
              ),
              trailing:
                  isSelected ? Icon(Icons.check_circle, color: color) : null,
              onTap: _isUploading || _medias.isEmpty
                  ? null
                  : () => _applyTemplate(template),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildDownloadSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Téléchargement',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Autoriser le téléchargement'),
              subtitle: const Text(
                'Les utilisateurs pourront demander à télécharger (watermark ajouté)',
                style: TextStyle(fontSize: 12),
              ),
              value: _allowDownload,
              onChanged: _isUploading
                  ? null
                  : (value) {
                      setState(() {
                        _allowDownload = value;
                      });
                    },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummarySection() {
    final freeCount =
        _medias.where((m) => m.accessType == MediaAccessType.free).length;
    final subscriptionCount = _medias
        .where((m) => m.accessType == MediaAccessType.subscription)
        .length;
    final payPerViewCount =
        _medias.where((m) => m.accessType == MediaAccessType.payPerView).length;

    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Résumé',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(),
            _buildSummaryRow('Total médias', '${_medias.length}'),
            if (freeCount > 0)
              _buildSummaryRow('Gratuits', '$freeCount', color: Colors.green),
            if (subscriptionCount > 0)
              _buildSummaryRow(
                'Abonnés',
                '$subscriptionCount',
                color: Colors.orange,
              ),
            if (payPerViewCount > 0)
              _buildSummaryRow(
                'Payants',
                '$payPerViewCount',
                color: Colors.red,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
