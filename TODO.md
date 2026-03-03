# 📋 TODO - Creator Platform

> Ce fichier liste toutes les fonctionnalités à implémenter. Cochez les cases au fur et à mesure de l'avancement.

---

## 🎨 UI/UX - Dashboard Créateur & Agence

### Navigation & Layout
- [ ] Ajouter le NavigationRail (menu latéral) sur toutes les pages du dashboard créateur
- [ ] Ajouter le NavigationRail sur toutes les pages du dashboard agence
- [ ] Créer un widget wrapper `DashboardLayout` pour éviter la duplication
- [ ] Gérer la sélection active du menu selon la route actuelle
- [ ] Responsive : NavigationRail → BottomNavigationBar sur mobile/tablette
- [ ] Ajouter un menu hamburger pour masquer/afficher le rail sur petit écran
- [ ] Dark mode toggle dans les paramètres

### Page Gestion du Contenu (Créateur)
- [x] **UI Upload de contenu**
  - [x] Bouton "Ajouter du contenu" (FAB ou header)
  - [x] Page complète d'upload (au lieu de modal)
  - [x] Sélection multi-fichiers (image/vidéo) via file picker
  - [x] Preview des images/vidéos avant upload
  - [x] Formulaire : titre, description, tags
  - [x] **Gestion multi-médias par post avec accès différencié**
    - [x] Chaque média peut avoir son propre niveau d'accès
    - [x] Templates rapides (1ère gratuite, 2 premières gratuites, etc.)
    - [x] Réorganisation des médias par drag & drop
    - [x] Configuration par média : FREE/SUBSCRIPTION/PAY_PER_VIEW
  - [x] Champ prix si PAY_PER_VIEW (par média)
  - [x] Toggle "Autoriser le téléchargement"
  - [x] Barre de progression d'upload
  - [x] Gestion des erreurs d'upload
  - [ ] **Backend integration (à faire)**
    - [ ] Upload réel vers S3/Cloudflare R2
    - [ ] API pour créer un post avec plusieurs médias
    - [ ] Génération automatique des thumbnails

- [ ] **Galerie de contenu**
  - [ ] Grid view des contenus uploadés
  - [ ] Card par contenu avec thumbnail
  - [ ] Affichage du type (image/vidéo), vues, likes
  - [ ] Badge selon le type d'accès (Gratuit/Abonné/Paje yant)
  - [ ] Menu actions (Modifier/Supprimer/Partager)
  - [ ] Filtres : Type (Image/Vidéo), Accès, Date
  - [ ] Tri : Plus récent, Plus vu, Plus aimé
  - [ ] Recherche par titre/tags
  - [ ] Pagination ou infinite scroll

- [ ] **Détails d'un contenu**
  - [ ] Modal/Page de détails
  - [ ] Statistiques : vues, likes, téléchargements
  - [ ] Liste des utilisateurs ayant demandé l'autorisation de téléchargement
  - [ ] Action : Autoriser/Refuser téléchargement par utilisateur
  - [ ] Modifier les infos (titre, description, prix, accès)
  - [ ] Supprimer le contenu (avec confirmation)

### Page Analytics (Créateur)
- [ ] **Vue d'ensemble**
  - [ ] Cards KPIs : Revenus total, Abonnés, Vues, Téléchargements
  - [ ] Graphique des revenus (7j, 30j, 12m)
  - [ ] Graphique des abonnements (nouveaux/annulations)
  - [ ] Top 5 contenus les plus vus
  - [ ] Taux d'engagement

- [ ] **Analytics détaillées**
  - [ ] Revenus par type (Abonnements vs Pay-per-view)
  - [ ] Répartition géographique (si consentement)
  - [ ] Heures de pointe d'engagement
  - [ ] Statistiques par contenu
  - [ ] Export des données (CSV/PDF)

### Page Monétisation (Créateur)
- [ ] **Configuration des prix**
  - [ ] Prix de l'abonnement mensuel (input + toggle activer/désactiver)
  - [ ] Prix par défaut pour les contenus pay-per-view
  - [ ] Preview de la page abonnement pour les clients

- [ ] **Historique des transactions**
  - [ ] Liste des transactions (abonnements, achats)
  - [ ] Filtres : Type, Date, Montant
  - [ ] Détails par transaction (utilisateur, date, montant, statut)
  - [ ] Calcul de la répartition si agence
  - [ ] Export des transactions

- [ ] **Retraits**
  - [ ] Solde disponible
  - [ ] Bouton "Demander un retrait"
  - [ ] Formulaire avec IBAN/PayPal
  - [ ] Historique des retraits (en attente, effectués)
  - [ ] Statut des retraits (pending, completed, failed)

### Page Parrainage (Créateur)
- [ ] **Code de parrainage**
  - [ ] Affichage du code unique
  - [ ] Bouton "Copier le code"
  - [ ] Bouton "Partager" (réseaux sociaux)
  - [ ] QR code du lien de parrainage
  - [ ] Lien d'inscription avec code pré-rempli

- [ ] **Statistiques**
  - [ ] Nombre de parrainages actifs
  - [ ] Commissions totales générées
  - [ ] Graphique des commissions dans le temps
  - [ ] Liste des utilisateurs parrainés
  - [ ] Détails par filleul (date inscription, transactions, commissions générées)

### Dashboard Agence
- [ ] **Vue d'ensemble**
  - [ ] Cards KPIs : Revenus total, Nombre de créateurs, Total abonnés
  - [ ] Graphique consolidé des revenus
  - [ ] Liste des créateurs de l'agence (cards avec photo/nom/stats)
  - [ ] Top performers du mois

- [ ] **Gestion des créateurs**
  - [ ] Liste complète des créateurs
  - [ ] Recherche/filtres
  - [ ] Ajouter un créateur (invitation ou assignation)
  - [ ] Retirer un créateur
  - [ ] Modifier le pourcentage de répartition par créateur
  - [ ] Voir le profil détaillé d'un créateur
  - [ ] Analytics individuelles par créateur

- [ ] **Analytics consolidées**
  - [ ] Revenus par créateur
  - [ ] Graphiques de performance
  - [ ] Comparaison entre créateurs
  - [ ] Export des données consolidées

- [ ] **Monétisation agence**
  - [ ] Configuration du pourcentage par défaut
  - [ ] Historique des répartitions
  - [ ] Solde de l'agence
  - [ ] Retraits pour l'agence

---

## 🔐 Authentification & Sécurité

### Backend
- [x] JWT authentication complète
- [x] Endpoint `/auth/me`
- [x] Guards pour protéger les routes
- [ ] Refresh tokens
- [ ] OAuth social (Google, Apple)
- [ ] 2FA (Two-factor authentication)
- [ ] Gestion des sessions multiples
- [ ] Blacklist des tokens révoqués

### Frontend
- [x] TokenService pour stocker le JWT
- [x] JWT Interceptor pour les requêtes
- [x] Auto-logout si 401
- [ ] Refresh automatique du token avant expiration
- [ ] Gestion des sessions multiples (logout all devices)
- [ ] Écran de réinitialisation de mot de passe
- [ ] Validation du mot de passe fort (8 chars, majuscule, chiffre, symbole)

---

## 📱 Mobile - Application Client

### Home Feed
- [ ] **Feed de contenu**
  - [ ] Infinite scroll des posts
  - [ ] Cards de contenu avec image/vidéo preview
  - [ ] Affichage créateur (photo, nom, badge vérifié)
  - [ ] Bouton like/favori
  - [ ] Protection screenshot sur le feed
  - [ ] Pull to refresh

- [ ] **Interactions**
  - [ ] Tap sur un post → Page détails
  - [ ] Double tap → Like
  - [ ] Tap sur le créateur → Profil créateur
  - [ ] Partage de profil créateur
  - [ ] Signaler un contenu

### Profil Créateur
- [ ] **Header**
  - [ ] Photo de profil + cover image
  - [ ] Nom, username, badge vérifié
  - [ ] Biographie
  - [ ] Stats : Abonnés, Publications
  - [ ] Bouton S'abonner / Abonné

- [ ] **Contenu**
  - [ ] Grid de thumbnails
  - [ ] Badge sur contenu payant (icône cadenas + prix)
  - [ ] Badge sur contenu abonné (icône étoile)
  - [ ] Tap sur contenu → Visualiseur ou paywall
  - [ ] Filtres : Tout / Photos / Vidéos

- [ ] **Abonnement**
  - [ ] Modal d'abonnement avec prix
  - [ ] Paiement Stripe
  - [ ] Confirmation et accès au contenu privé

### Visualiseur de Contenu
- [ ] **Image viewer**
  - [ ] Zoom/Pan gestures
  - [ ] Protection screenshot (floutage automatique)
  - [ ] Watermark visible si téléchargement autorisé
  - [ ] Bouton télécharger (si autorisé)
  - [ ] Bouton demander autorisation (si non autorisé)
  - [ ] Bouton like/favori
  - [ ] Swipe pour contenu suivant/précédent

- [ ] **Vidéo player**
  - [ ] Player avec controls (play/pause, timeline, volume)
  - [ ] Protection screenshot pendant lecture
  - [ ] Fullscreen mode
  - [ ] Qualité vidéo (SD/HD si disponible)
  - [ ] Téléchargement si autorisé

### Recherche & Découverte
- [ ] **Recherche**
  - [ ] Barre de recherche
  - [ ] Recherche de créateurs (nom, username)
  - [ ] Suggestions de recherche
  - [ ] Historique des recherches
  - [ ] Résultats avec preview

- [ ] **Catégories**
  - [ ] Liste des catégories/tags
  - [ ] Navigation par catégorie
  - [ ] Créateurs populaires par catégorie

- [ ] **Explore**
  - [ ] Créateurs recommandés
  - [ ] Trending content
  - [ ] Nouveaux créateurs

### Profil Utilisateur
- [ ] **Infos personnelles**
  - [ ] Photo de profil
  - [ ] Nom, email
  - [ ] Modifier les informations
  - [ ] Changer le mot de passe

- [ ] **Mes abonnements**
  - [ ] Liste des créateurs suivis
  - [ ] Statut de l'abonnement (actif/expiré)
  - [ ] Gérer l'abonnement (annuler/renouveler)
  - [ ] Historique des paiements

- [ ] **Mes achats**
  - [ ] Liste des contenus achetés
  - [ ] Accès rapide au contenu
  - [ ] Historique des transactions

- [ ] **Mes téléchargements**
  - [ ] Liste des contenus téléchargés
  - [ ] Statut de la demande (en attente/autorisé/refusé)

- [ ] **Paramètres**
  - [ ] Notifications (push, email)
  - [ ] Langue
  - [ ] Mode sombre
  - [ ] Confidentialité
  - [ ] Déconnexion

---

## 💰 Monétisation & Paiements

### Stripe Integration
- [ ] **Backend**
  - [ ] Créer des comptes Stripe Connect pour créateurs
  - [ ] Créer des comptes Stripe Connect pour agences
  - [ ] Webhooks Stripe (subscription created, updated, cancelled, payment succeeded)
  - [ ] Gérer les abonnements récurrents
  - [ ] Gérer les paiements one-time
  - [ ] Calcul automatique de la répartition agence
  - [ ] Transferts vers comptes Stripe Connect
  - [ ] Gestion des échecs de paiement
  - [ ] Gestion des remboursements

- [ ] **Frontend**
  - [ ] Intégration Stripe Checkout pour abonnements
  - [ ] Intégration Stripe Checkout pour achats one-time
  - [ ] Carte de crédit sauvegardée (optional)
  - [ ] Historique des paiements
  - [ ] Télécharger les factures
  - [ ] Gérer les méthodes de paiement

### Commissions & Répartition
- [ ] **Backend**
  - [ ] Calcul automatique à chaque transaction
  - [ ] Créer enregistrement dans `revenue_distributions`
  - [ ] Calcul commission parrainage (10% abonnements, 5% achats)
  - [ ] Créer enregistrement dans `referral_transactions`
  - [ ] API pour récupérer les statistiques de répartition

- [ ] **Frontend Créateur**
  - [ ] Dashboard montrant la répartition
  - [ ] Si agence : afficher part agence vs part créateur
  - [ ] Graphique de l'évolution

- [ ] **Frontend Agence**
  - [ ] Dashboard de répartition par créateur
  - [ ] Total des commissions
  - [ ] Export des données

---

## 📤 Upload & Stockage

### Backend
- [ ] **Stockage fichiers**
  - [ ] Configuration S3 / Cloudflare R2
  - [ ] Endpoint upload avec multipart/form-data
  - [ ] Génération de signed URLs pour l'upload direct
  - [ ] Validation : type fichier, taille max (ex: 50MB images, 500MB vidéos)
  - [ ] Génération de thumbnails automatique (images)
  - [ ] Transcoding vidéo (plusieurs qualités : 360p, 720p, 1080p)
  - [ ] Compression automatique
  - [ ] CDN pour la diffusion

- [ ] **Watermarking automatique**
  - [ ] Ajout watermark visible sur les images téléchargées
  - [ ] Format : "User ID: xxx | Hash: yyy"
  - [ ] Position : bas à droite, semi-transparent
  - [ ] Ajout métadonnées EXIF (userId, emailHash, contentId, downloadDate)

### Frontend
- [ ] **Upload UI**
  - [ ] File picker (cross-platform)
  - [ ] Drag & drop (web/desktop)
  - [ ] Preview avant upload
  - [ ] Barre de progression
  - [ ] Upload en arrière-plan
  - [ ] Retry automatique si échec
  - [ ] Queue d'uploads multiples

---

## 🔒 Protection & Sécurité Avancée

### Screenshot Protection
- [ ] **iOS**
  - [ ] Détection via `UIApplicationUserDidTakeScreenshotNotification`
  - [ ] Floutage automatique du contenu
  - [ ] Overlay warning "Screenshot détecté"
  - [ ] Log de l'événement (qui, quand, quel contenu)

- [ ] **Android**
  - [ ] FLAG_SECURE sur les activités sensibles
  - [ ] Détection via MediaProjection (screen recording)
  - [ ] Floutage automatique
  - [ ] Warning toast

- [ ] **Web**
  - [ ] Détection raccourcis clavier (PrintScreen, Cmd+Shift+3/4)
  - [ ] Overlay semi-transparent (rend le screenshot moins exploitable)
  - [ ] Watermark dynamique qui bouge
  - [ ] Détection via browser APIs (limité)

### Watermarking & Traçabilité
- [ ] **Images**
  - [x] Service de watermarking existant (à tester)
  - [ ] Watermark visible (userId + emailHash)
  - [ ] Métadonnées EXIF injectées
  - [ ] Possibilité de tracer les fuites

- [ ] **Vidéos**
  - [ ] Watermark dynamique (change de position)
  - [ ] Watermark semi-transparent avec userId
  - [ ] Métadonnées vidéo (container metadata)

### Modération
- [ ] **Backend**
  - [ ] Système de signalement (report)
  - [ ] Modération manuelle (dashboard admin)
  - [ ] Ban temporaire / permanent d'utilisateur
  - [ ] Ban de contenu
  - [ ] API de modération automatique (AWS Rekognition, Google Vision)
  - [ ] Détection de contenu inapproprié avant publication

- [ ] **Frontend**
  - [ ] Bouton "Signaler" sur contenu
  - [ ] Formulaire de signalement (raison, détails)
  - [ ] Interface admin de modération (liste signalements, actions)

---

## 🔔 Notifications

### Backend
- [ ] **Push Notifications**
  - [ ] Configuration Firebase Cloud Messaging (FCM)
  - [ ] Envoi notifs sur nouveaux posts d'un créateur suivi
  - [ ] Envoi notifs sur nouvel abonné (pour créateur)
  - [ ] Envoi notifs sur autorisation téléchargement accordée
  - [ ] Envoi notifs sur expiration abonnement
  - [ ] Gestion des préférences de notifications

### Frontend
- [ ] **Configuration**
  - [ ] Demander permission notifications au premier lancement
  - [ ] Enregistrer le device token
  - [ ] Gérer les préférences (activer/désactiver par type)
  - [ ] Affichage des notifications in-app
  - [ ] Badge count sur l'icône app

---

## 📊 Analytics & Tracking

### Backend
- [ ] **Événements trackés**
  - [ ] Vues de contenu
  - [ ] Likes
  - [ ] Partages
  - [ ] Abonnements
  - [ ] Achats
  - [ ] Téléchargements
  - [ ] Screenshots détectés
  - [ ] Durée de visionnage (vidéos)

- [ ] **Agrégation**
  - [ ] Calcul stats par contenu
  - [ ] Calcul stats par créateur
  - [ ] Calcul stats agence consolidées
  - [ ] Export données (CSV, JSON)

### Frontend
- [ ] **Tableaux de bord**
  - [ ] Graphiques avec chart library (fl_chart ou charts_flutter)
  - [ ] KPIs en temps réel
  - [ ] Filtres temporels (7j, 30j, 12m, custom)
  - [ ] Drill-down (clic sur graphique → détails)

---

## 🎁 Système de Parrainage

### Backend
- [x] Modèle Prisma existant
- [ ] **API Endpoints**
  - [ ] POST /referrals - Créer code de parrainage
  - [ ] GET /referrals/:userId - Récupérer stats
  - [ ] POST /referrals/apply - Appliquer code lors inscription
  - [ ] GET /referrals/:userId/transactions - Historique commissions

- [ ] **Calcul automatique**
  - [ ] Hook sur transaction : calculer commission
  - [ ] Créer enregistrement ReferralTransaction
  - [ ] Créditer le compte du parrain

### Frontend
- [ ] **Page parrainage créateur**
  - [ ] Affichage code
  - [ ] Copier / Partager
  - [ ] QR code
  - [ ] Stats filleuls
  - [ ] Historique commissions

- [ ] **Inscription avec code**
  - [ ] Champ "Code de parrainage" sur formulaire inscription
  - [ ] Validation du code en temps réel
  - [ ] Message de confirmation si code valide

---

## 🌍 Internationalisation (i18n)

- [x] Configuration i18n (FR, EN, ES, DE, IT)
- [x] Fichiers ARB avec traductions de base
- [ ] **Compléter les traductions**
  - [ ] Traduire tous les nouveaux écrans
  - [ ] Traduire les messages d'erreur
  - [ ] Traduire les emails (si envoi d'emails)
  - [ ] Vérifier cohérence des traductions

- [ ] **Sélection de langue**
  - [ ] Paramètres utilisateur
  - [ ] Persister le choix (SharedPreferences)
  - [ ] Sync avec backend (champ language dans User)
  - [ ] Détection automatique de la locale du device

---

## 🧪 Tests

### Backend
- [ ] **Tests unitaires**
  - [ ] AuthService
  - [ ] JWT Strategy
  - [ ] Repositories
  - [ ] Calcul répartition agence
  - [ ] Calcul commissions parrainage

- [ ] **Tests e2e**
  - [ ] Flow complet login → upload → purchase
  - [ ] Flow abonnement
  - [ ] Flow parrainage

### Frontend
- [ ] **Tests unitaires**
  - [ ] BLoCs (tous les events/states)
  - [ ] Repositories
  - [ ] Services (TokenService, WatermarkService)

- [ ] **Tests widgets**
  - [ ] Écrans principaux
  - [ ] Formulaires
  - [ ] Navigation

- [ ] **Tests d'intégration**
  - [ ] Flow login → dashboard
  - [ ] Flow upload contenu
  - [ ] Flow achat contenu

---

## 🚀 DevOps & Déploiement

### Backend
- [ ] **CI/CD**
  - [ ] GitHub Actions / GitLab CI
  - [ ] Build automatique sur push
  - [ ] Tests automatiques
  - [ ] Déploiement automatique (staging/prod)

- [ ] **Infrastructure**
  - [ ] Configuration Docker production
  - [ ] Déploiement sur cloud (AWS, GCP, Azure, Railway, Fly.io)
  - [ ] Base de données managée (RDS, Cloud SQL)
  - [ ] Redis pour cache (sessions, rate limiting)
  - [ ] Monitoring (Sentry, DataDog, New Relic)
  - [ ] Logs centralisés

### Frontend
- [ ] **Build & Release**
  - [ ] Configuration des flavors (dev, staging, prod)
  - [ ] Build automatique
  - [ ] Déploiement web sur CDN (Vercel, Netlify)
  - [ ] Soumission App Store (iOS)
  - [ ] Soumission Play Store (Android)

---

## 📚 Documentation

- [x] README.md principal
- [x] CLAUDE.md (guidance pour Claude Code)
- [ ] API documentation (Swagger/OpenAPI)
- [ ] Guide d'installation développeur
- [ ] Guide de contribution
- [ ] Architecture decision records (ADRs)
- [ ] User guide (guide utilisateur final)
- [ ] Privacy policy & Terms of service

---

## 🐛 Bugs & Améliorations

### Bugs connus
- [ ] (À remplir au fur et à mesure)

### Améliorations futures
- [ ] Messages privés entre clients et créateurs
- [ ] Stories éphémères (24h)
- [ ] Live streaming
- [ ] Système de tips/pourboires
- [ ] Wishlist de contenus
- [ ] Commentaires sur les posts
- [ ] Reactions (emojis) sur les posts
- [ ] Mode hors ligne (télécharger contenu pour voir sans connexion)

---

**Dernière mise à jour** : 2026-01-23
