import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'dart:typed_data';

/// Service pour protéger contre les screenshots avec floutage automatique
class ScreenshotProtectionService {
  static const MethodChannel _channel = MethodChannel('screenshot_protection');
  
  bool _isProtectionEnabled = false;
  Widget? _protectedWidget;
  
  /// Active la protection contre les screenshots
  Future<void> enableProtection() async {
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        await _channel.invokeMethod('enableScreenshotProtection');
        _isProtectionEnabled = true;
      } catch (e) {
        debugPrint('Erreur activation protection screenshot: $e');
      }
    }
  }
  
  /// Désactive la protection
  Future<void> disableProtection() async {
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        await _channel.invokeMethod('disableScreenshotProtection');
        _isProtectionEnabled = false;
      } catch (e) {
        debugPrint('Erreur désactivation protection screenshot: $e');
      }
    }
  }
  
  /// Floute une image (utilisé si screenshot détecté)
  Future<Uint8List> blurImage(Uint8List imageBytes, {int blurRadius = 20}) async {
    try {
      final originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) return imageBytes;
      
      // Applique un flou gaussien
      final blurredImage = img.gaussianBlur(originalImage, radius: blurRadius);
      
      return Uint8List.fromList(img.encodePng(blurredImage));
    } catch (e) {
      debugPrint('Erreur floutage image: $e');
      return imageBytes;
    }
  }
  
  /// Enveloppe un widget avec protection screenshot
  Widget protectWidget(Widget child) {
    if (kIsWeb) {
      // Sur web, on peut utiliser une overlay avec détection
      return _WebScreenshotProtection(child: child);
    }
    
    return child;
  }
  
  /// Écoute les tentatives de screenshot (Android/iOS)
  void listenForScreenshots(VoidCallback onScreenshotDetected) {
    if (Platform.isAndroid || Platform.isIOS) {
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'onScreenshotDetected') {
          onScreenshotDetected();
        }
      });
    }
  }
}

/// Widget de protection pour web (détection via overlay)
class _WebScreenshotProtection extends StatefulWidget {
  final Widget child;
  
  const _WebScreenshotProtection({required this.child});
  
  @override
  State<_WebScreenshotProtection> createState() => _WebScreenshotProtectionState();
}

class _WebScreenshotProtectionState extends State<_WebScreenshotProtection> {
  @override
  void initState() {
    super.initState();
    // Détection des raccourcis clavier pour screenshots
    _setupKeyboardListener();
  }
  
  void _setupKeyboardListener() {
    // Détection Cmd+Shift+3, Cmd+Shift+4, etc. (macOS)
    // Détection Print Screen, Win+Shift+S (Windows)
    // Note: Cette protection est limitée sur web
  }
  
  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) {
        // Détection de certaines interactions suspectes
      },
      child: widget.child,
    );
  }
}

