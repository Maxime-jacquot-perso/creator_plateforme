# Notes d'Implémentation

## 🔧 Configuration Requise

### Packages Natifs pour Screenshot Protection

Le package `screenshot_protection` dans `pubspec.yaml` nécessite une implémentation native. Voici ce qu'il faut ajouter:

### iOS (ios/Runner/AppDelegate.swift)

```swift
import Flutter
import UIKit

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Détection des screenshots
    NotificationCenter.default.addObserver(
      forName: UIApplication.userDidTakeScreenshotNotification,
      object: nil,
      queue: .main
    ) { _ in
      // Notifier Flutter
      let channel = FlutterMethodChannel(
        name: "screenshot_protection",
        binaryMessenger: self.window?.rootViewController as! FlutterBinaryMessenger
      )
      channel.invokeMethod("onScreenshotDetected", arguments: nil)
    }
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

### Android (android/app/src/main/kotlin/.../MainActivity.kt)

```kotlin
import android.media.projection.MediaProjectionManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "screenshot_protection"
    
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "enableScreenshotProtection") {
                // Activer la protection
                window.setFlags(
                    WindowManager.LayoutParams.FLAG_SECURE,
                    WindowManager.LayoutParams.FLAG_SECURE
                )
                result.success(true)
            } else if (call.method == "disableScreenshotProtection") {
                // Désactiver la protection
                window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                result.success(true)
            } else {
                result.notImplemented()
            }
        }
    }
}
```

## 📦 Configuration Backend

### Variables d'Environnement

Créer un fichier `.env` (à ne pas commiter):

```env
API_BASE_URL=https://api.creatorplatform.com
STRIPE_PUBLISHABLE_KEY=pk_live_...
STRIPE_SECRET_KEY=sk_live_...
AWS_ACCESS_KEY_ID=...
AWS_SECRET_ACCESS_KEY=...
AWS_S3_BUCKET=creator-platform-media
DATABASE_URL=postgresql://...
REDIS_URL=redis://...
```

## 🗄️ Schéma de Base de Données (Exemple)

### Users
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  username VARCHAR(100) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL, -- 'client', 'creator', 'agency'
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Creators
```sql
CREATE TABLE creators (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  username VARCHAR(100) UNIQUE NOT NULL,
  is_private BOOLEAN DEFAULT FALSE,
  subscription_price DECIMAL(10,2),
  agency_id UUID REFERENCES agencies(id),
  agency_revenue_share DECIMAL(5,2) DEFAULT 30.0,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Agencies
```sql
CREATE TABLE agencies (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  name VARCHAR(255) NOT NULL,
  default_revenue_share DECIMAL(5,2) DEFAULT 30.0,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Content
```sql
CREATE TABLE content (
  id UUID PRIMARY KEY,
  creator_id UUID REFERENCES creators(id),
  type VARCHAR(20) NOT NULL, -- 'image', 'video'
  url TEXT NOT NULL,
  access_type VARCHAR(20) NOT NULL, -- 'free', 'subscription', 'payperview'
  price DECIMAL(10,2),
  allow_download BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Revenue Distribution
```sql
CREATE TABLE revenue_distributions (
  id UUID PRIMARY KEY,
  transaction_id UUID NOT NULL,
  creator_id UUID REFERENCES creators(id),
  agency_id UUID REFERENCES agencies(id),
  total_amount DECIMAL(10,2) NOT NULL,
  agency_share DECIMAL(10,2) NOT NULL,
  creator_share DECIMAL(10,2) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Referrals
```sql
CREATE TABLE referrals (
  id UUID PRIMARY KEY,
  referrer_id UUID NOT NULL,
  referrer_type VARCHAR(20), -- 'creator', 'agency'
  referral_code VARCHAR(50) UNIQUE NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE referral_transactions (
  id UUID PRIMARY KEY,
  referral_id UUID REFERENCES referrals(id),
  transaction_type VARCHAR(50) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  commission DECIMAL(10,2) NOT NULL,
  commission_rate DECIMAL(5,2) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);
```

## 🔄 Workflow de Répartition Agence

1. **Transaction effectuée** (abonnement ou achat)
2. **Récupérer le créateur** et son `agency_id` et `agency_revenue_share`
3. **Calculer les parts**:
   - Si agence: `agency_share = amount * (agency_revenue_share / 100)`
   - `creator_share = amount - agency_share`
4. **Créer les enregistrements** dans `revenue_distributions`
5. **Créditer les comptes** (créateur et agence)

## 🎁 Workflow de Parrainage

1. **Créateur/Agence crée un code** → Enregistré dans `referrals`
2. **Nouvel utilisateur s'inscrit** avec le code
3. **Lier le parrainage** dans la table `referrals` (ajouter `referred_user_id`)
4. **À chaque transaction du parrainé**:
   - Calculer la commission selon le type
   - Créer un enregistrement dans `referral_transactions`
   - Créditer le compte du parrain

## 📸 Workflow de Téléchargement avec Métadonnées

1. **Client demande l'autorisation** → Notification au créateur
2. **Créateur autorise** → `isDownloadAuthorized = true`
3. **Client télécharge**:
   - Backend génère l'image avec watermark visible
   - Ajoute les métadonnées EXIF:
     - `userId`: ID du client
     - `userEmailHash`: Hash SHA256 de l'email
     - `contentId`: ID du contenu
     - `downloadDate`: Timestamp
     - `platform`: "CreatorPlatform"
4. **Image téléchargée** contient toutes les infos de traçabilité

## 🚀 Commandes Utiles

```bash
# Générer les fichiers .g.dart pour Retrofit
flutter pub run build_runner build --delete-conflicting-outputs

# Lancer sur mobile
flutter run

# Lancer sur web
flutter run -d chrome

# Build pour production
flutter build apk --release  # Android
flutter build ios --release  # iOS
flutter build web --release  # Web
```

