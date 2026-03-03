import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:creator_platform/domain/entities/content_entity.dart';

class UploadContentDialog extends StatefulWidget {
  const UploadContentDialog({super.key});

  @override
  State<UploadContentDialog> createState() => _UploadContentDialogState();
}

class _UploadContentDialogState extends State<UploadContentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _tagsController = TextEditingController();
  final _priceController = TextEditingController();

  File? _selectedFile;
  String? _fileName;
  ContentType? _contentType;
  ContentAccessType _accessType = ContentAccessType.free;
  bool _allowDownload = false;
  bool _isUploading = false;
  double _uploadProgress = 0.0;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _tagsController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4', 'mov', 'avi'],
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = File(result.files.single.path!);
        final fileName = result.files.single.name;
        final extension = fileName.split('.').last.toLowerCase();

        setState(() {
          _selectedFile = file;
          _fileName = fileName;

          // Déterminer le type de contenu
          if (['jpg', 'jpeg', 'png'].contains(extension)) {
            _contentType = ContentType.image;
          } else if (['mp4', 'mov', 'avi'].contains(extension)) {
            _contentType = ContentType.video;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de la sélection du fichier: $e')),
        );
      }
    }
  }

  Future<void> _uploadContent() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez sélectionner un fichier')),
      );
      return;
    }

    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
    });

    try {
      // Simulation de l'upload avec progression
      for (int i = 0; i <= 100; i += 10) {
        await Future.delayed(const Duration(milliseconds: 200));
        if (mounted) {
          setState(() {
            _uploadProgress = i / 100;
          });
        }
      }

      // TODO: Implémenter l'upload réel vers le backend
      // - Upload du fichier vers S3/R2
      // - Appel API pour créer le contenu
      // - Génération du thumbnail si vidéo

      if (mounted) {
        Navigator.of(context).pop(true); // Retourner true si succès
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contenu uploadé avec succès !'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de l\'upload: $e'),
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

  Widget _buildFilePreview() {
    if (_selectedFile == null) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 2, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey[100],
        ),
        child: InkWell(
          onTap: _pickFile,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.cloud_upload, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'Cliquez pour sélectionner un fichier',
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  'Images: JPG, PNG • Vidéos: MP4, MOV, AVI',
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: 200,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _contentType == ContentType.image
                      ? Icons.image
                      : Icons.video_library,
                  size: 64,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(height: 8),
                Text(
                  _fileName ?? '',
                  style: const TextStyle(fontSize: 14),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.red),
              onPressed: () {
                setState(() {
                  _selectedFile = null;
                  _fileName = null;
                  _contentType = null;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ajouter du contenu',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Preview / File picker
                      _buildFilePreview(),
                      const SizedBox(height: 24),

                      // Titre
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Titre',
                          hintText: 'Donnez un titre à votre contenu',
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
                          hintText: 'Décrivez votre contenu',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.description),
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 16),

                      // Tags
                      TextFormField(
                        controller: _tagsController,
                        decoration: const InputDecoration(
                          labelText: 'Tags',
                          hintText: 'Ex: fashion, lifestyle, travel (séparés par des virgules)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.tag),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Type d'accès
                      const Text(
                        'Type d\'accès',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SegmentedButton<ContentAccessType>(
                        segments: const [
                          ButtonSegment(
                            value: ContentAccessType.free,
                            label: Text('Gratuit'),
                            icon: Icon(Icons.public),
                          ),
                          ButtonSegment(
                            value: ContentAccessType.subscription,
                            label: Text('Abonné'),
                            icon: Icon(Icons.star),
                          ),
                          ButtonSegment(
                            value: ContentAccessType.payPerView,
                            label: Text('Payant'),
                            icon: Icon(Icons.lock),
                          ),
                        ],
                        selected: {_accessType},
                        onSelectionChanged: (Set<ContentAccessType> selected) {
                          setState(() {
                            _accessType = selected.first;
                          });
                        },
                      ),
                      const SizedBox(height: 16),

                      // Prix (si payant)
                      if (_accessType == ContentAccessType.payPerView) ...[
                        TextFormField(
                          controller: _priceController,
                          decoration: const InputDecoration(
                            labelText: 'Prix',
                            hintText: '9.99',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.euro),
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
                          validator: (value) {
                            if (_accessType == ContentAccessType.payPerView) {
                              if (value == null || value.isEmpty) {
                                return 'Le prix est obligatoire pour un contenu payant';
                              }
                              final price = double.tryParse(value);
                              if (price == null || price <= 0) {
                                return 'Veuillez entrer un prix valide';
                              }
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Autoriser le téléchargement
                      SwitchListTile(
                        title: const Text('Autoriser le téléchargement'),
                        subtitle: const Text(
                          'Les utilisateurs pourront demander à télécharger ce contenu (watermark ajouté)',
                        ),
                        value: _allowDownload,
                        onChanged: (value) {
                          setState(() {
                            _allowDownload = value;
                          });
                        },
                      ),

                      // Barre de progression
                      if (_isUploading) ...[
                        const SizedBox(height: 24),
                        LinearProgressIndicator(value: _uploadProgress),
                        const SizedBox(height: 8),
                        Text(
                          'Upload en cours... ${(_uploadProgress * 100).toInt()}%',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Boutons d'action
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isUploading
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Annuler'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: _isUploading ? null : _uploadContent,
                    icon: _isUploading
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.cloud_upload),
                    label: Text(_isUploading ? 'Upload...' : 'Uploader'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
