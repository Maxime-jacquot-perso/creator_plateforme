# Creator Platform

Plateforme mobile et web pour créateurs de contenu premium permettant la vente de photos et vidéos avec protection avancée.

## 🚀 Fonctionnalités

### Pour les Clients
- 📱 Application mobile iOS/Android
- 👤 Profils de créateurs style Instagram
- 🔒 Protection contre les screenshots (floutage automatique)
- 💳 Achat de contenu (abonnements ou à l'unité)
- 📥 Téléchargement autorisé par le créateur
- 🔍 Métadonnées de traçabilité sur les médias téléchargés

### Pour les Créateurs
- 🌐 Dashboard web Flutter
- 📊 Analytics et statistiques
- 💰 Gestion des revenus
- 🔐 Profils privés avec validation d'abonnement
- 📸 Upload et gestion de contenu
- ⚙️ Paramètres de téléchargement

### Pour les Agences
- 🏢 Dashboard web pour gérer plusieurs créateurs
- 💵 Répartition automatique de la monétisation
- 📈 Analytics consolidés
- 👥 Gestion d'équipe

### Système de Parrainage
- 🎁 Code de parrainage unique
- 💰 Commissions sur les abonnements
- 📊 Suivi des parrainages

## 🏗️ Architecture

```
lib/
├── core/              # Configuration, constants, utils
├── data/              # Repositories, data sources, models
├── domain/            # Business logic, entities, use cases
├── presentation/      # UI, widgets, screens, blocs
│   ├── mobile/       # Écrans spécifiques mobile
│   └── web/          # Écrans spécifiques web
└── main.dart
```

## 🛠️ Technologies

- **Flutter** (Mobile + Web)
- **BLoC** pour la gestion d'état
- **GoRouter** pour la navigation
- **Dio** pour les appels API
- **Hive** pour le stockage local
- **Stripe** pour les paiements
- **NestJs** pour le backend
- **Prisma** pour l'ORM
- **PostgreSQL** pour la base de données

## 📦 Installation

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🚦 Démarrage

```bash
# Mobile
flutter run

# Web
flutter run -d chrome
```

```bash
# Backend
cd creator_backend
docker compose up -d
npm install
npm run prisma:generate
npm run prisma:migrate
npm run start:dev


## 🔐 Sécurité

- Protection contre les screenshots avec floutage automatique
- Watermarking dynamique avec métadonnées
- Chiffrement des données sensibles
- Authentification sécurisée

