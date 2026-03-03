class AppConfig {
  static late String apiBaseUrl;
  static late String stripePublishableKey;
  static late bool isProduction;

  // IP par défaut du Mac pour le développement (à modifier avec votre IP locale)
  // Pour trouver votre IP: ifconfig | grep "inet " | grep -v 127.0.0.1
  // Exemple: '192.168.1.100' ou '10.0.0.5'
  static const String _defaultBackendIp =
      '192.168.1.134'; // ⚠️ MODIFIEZ CETTE IP

  static Future<void> initialize() async {
    isProduction = const bool.fromEnvironment('dart.vm.product');
    print('isProduction: $isProduction');

    if (isProduction) {
      apiBaseUrl = 'https://api.creatorplatform.com';
    } else {
      // Permet de définir l'IP via --dart-define=BACKEND_IP=192.168.1.100
      // Sinon utilise la valeur par défaut
      final backendIp = const String.fromEnvironment(
        'BACKEND_IP',
        defaultValue: _defaultBackendIp,
      );
      apiBaseUrl = 'http://$backendIp:3000';
    }

    print('apiBaseUrl: $apiBaseUrl');
    stripePublishableKey = isProduction ? 'pk_live_...' : 'pk_test_...';
  }
}
