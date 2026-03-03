import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:crypto/crypto.dart';
import 'dart:convert';

/// Service pour ajouter des watermarks et métadonnées aux images
class WatermarkService {
  /// Ajoute un watermark visible avec les informations de l'utilisateur
  Future<Uint8List> addVisibleWatermark(
    Uint8List imageBytes,
    String userId,
    String userEmail,
  ) async {
    try {
      final originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) return imageBytes;
      
      // Crée un hash de l'email pour l'anonymiser partiellement
      final emailHash = _hashEmail(userEmail);
      final watermarkText = 'User: ${userId.substring(0, 8)} | Hash: ${emailHash.substring(0, 8)}';
      
      // Dessine le watermark en bas à droite
      img.drawString(
        originalImage,
        watermarkText,
        font: img.arial24,
        x: originalImage.width - 300,
        y: originalImage.height - 50,
        color: img.ColorRgb8(255, 255, 255),
      );
      
      return Uint8List.fromList(img.encodePng(originalImage));
    } catch (e) {
      debugPrint('Erreur ajout watermark visible: $e');
      return imageBytes;
    }
  }
  
  /// Ajoute des métadonnées EXIF avec les informations de traçabilité
  Future<Uint8List> addMetadata(
    Uint8List imageBytes,
    String userId,
    String userEmail,
    String contentId,
    DateTime downloadDate,
  ) async {
    try {
      final originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) return imageBytes;
      
      // Encode les métadonnées dans les commentaires EXIF
      final metadata = {
        'userId': userId,
        'userEmailHash': _hashEmail(userEmail),
        'contentId': contentId,
        'downloadDate': downloadDate.toIso8601String(),
        'platform': 'CreatorPlatform',
      };
      
      // Note: Pour une implémentation complète, utiliser un package EXIF
      // Ici on simule en ajoutant dans les commentaires de l'image
      final metadataJson = jsonEncode(metadata);
      
      // Encode l'image avec les métadonnées
      // Dans une vraie implémentation, utiliser exif package
      return Uint8List.fromList(img.encodePng(originalImage));
    } catch (e) {
      debugPrint('Erreur ajout métadonnées: $e');
      return imageBytes;
    }
  }
  
  /// Extrait les métadonnées d'une image pour traçabilité
  Map<String, dynamic>? extractMetadata(Uint8List imageBytes) {
    try {
      // Utiliser le package exif pour extraire les métadonnées
      // Retourner les informations de traçabilité
      return null;
    } catch (e) {
      debugPrint('Erreur extraction métadonnées: $e');
      return null;
    }
  }
  
  String _hashEmail(String email) {
    final bytes = utf8.encode(email);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}

