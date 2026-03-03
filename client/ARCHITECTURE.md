# Architecture du Projet Creator Platform

## 📐 Structure du Projet

```
lib/
├── core/                          # Configuration et utilitaires centraux
│   ├── config/                    # Configuration de l'application
│   ├── di/                        # Injection de dépendances (GetIt)
│   ├── router/                    # Navigation (GoRouter)
│   ├── security/                  # Protection screenshots, watermarking
│   └── theme/                     # Thème de l'application
│
├── data/                          # Couche de données
│   ├── datasources/
│   │   └── remote/                # API service (Retrofit)
│   └── repositories/              # Implémentations des repositories
│
├── domain/                        # Logique métier
│   ├── entities/                  # Modèles de données
│   └── repositories/              # Interfaces des repositories
│
└── presentation/                  # Interface utilisateur
    ├── bloc/                      # Gestion d'état (BLoC)
    │   ├── auth/
    │   ├── creator/
    │   ├── agency/
    │   ├── content/
    │   └── referral/
    └── screens/                   # Écrans de l'application
        ├── auth/                  # Authentification
        ├── mobile/                # Écrans spécifiques mobile
        └── web/                   # Écrans spécifiques web
```

## 🔐 Système de Protection

### Protection contre les Screenshots
- **Mobile (iOS/Android)**: Utilisation de `screenshot_protection` avec floutage automatique
- **Web**: Détection via overlay et raccourcis clavier (limité)
- **Floutage obligatoire**: Toute tentative de screenshot floute automatiquement le contenu

### Watermarking et Métadonnées
- **Watermark visible**: ID utilisateur + hash email en bas de l'image
- **Métadonnées EXIF**: 
  - User ID
  - Email hash
  - Content ID
  - Date de téléchargement
  - Platform identifier

## 👥 Système de Rôles

### Client
- Consulte les profils de créateurs
- S'abonne aux créateurs
- Achete du contenu (abonnement ou à l'unité)
- Demande l'autorisation de téléchargement

### Créateur
- Dashboard web pour gérer son contenu
- Upload photos/vidéos
- Gère les abonnements et prix
- Autorise les téléchargements
- Profil privé avec validation d'abonnement
- Analytics et revenus

### Agence
- Dashboard web pour gérer plusieurs créateurs
- Répartition automatique des revenus
- Analytics consolidés
- Gestion des créateurs de l'agence

## 💰 Système de Monétisation

### Pour les Créateurs
- **Abonnements**: Mensuel/annuel
- **Pay-per-view**: Achat à l'unité
- **Téléchargements autorisés**: Le créateur peut autoriser individuellement

### Pour les Agences
- **Répartition configurable**: Pourcentage par défaut (30%) ou personnalisé par créateur
- **Calcul automatique**: 
  - Revenu total du créateur
  - Part agence (X%)
  - Part créateur (100-X%)

### Système de Parrainage
- **Code unique**: Généré pour chaque créateur/agence
- **Commissions**:
  - 10% sur les abonnements
  - 5% sur les achats à l'unité
- **Suivi**: Transactions et statistiques

## 🔄 Flux de Données

```
UI (Screens)
    ↓
BLoC (Events/States)
    ↓
Repository (Interface)
    ↓
Repository Implementation
    ↓
API Service (Retrofit)
    ↓
Backend API
```

## 📱 Multi-Plateforme

### Mobile (iOS/Android)
- Application native avec Flutter
- Protection screenshot native
- Expérience optimisée tactile

### Web (Flutter Web)
- Dashboard créateurs et agences
- Responsive design
- Protection limitée (détection basique)

## 🚀 Prochaines Étapes

1. **Backend API**: Implémenter les endpoints REST
2. **Paiements**: Intégrer Stripe
3. **Upload**: Gérer l'upload de fichiers vers S3/Cloudflare
4. **Notifications**: Push notifications pour nouvelles publications
5. **Modération**: Système de modération du contenu
6. **Analytics**: Graphiques et statistiques détaillées

