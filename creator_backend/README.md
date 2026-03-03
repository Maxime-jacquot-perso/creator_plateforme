# Creator Platform Backend

Backend NestJS avec Prisma et PostgreSQL pour la plateforme Creator Platform.

## 🚀 Démarrage rapide

### Prérequis
- Node.js 20+
- Docker et Docker Compose
- npm ou yarn

### Installation

1. **Installer les dépendances**
```bash
npm install
```

2. **Démarrer la base de données avec Docker**
```bash
docker compose up -d postgres
```

3. **Configurer les variables d'environnement**
```bash
cp .env.example .env
# Éditer .env avec vos valeurs
```

4. **Générer le client Prisma**
```bash
npm run prisma:generate
```

5. **Créer les migrations et la base de données**
```bash
npm run prisma:migrate
```

6. **Démarrer le serveur en développement**
```bash
npm run start:dev
```

Le serveur sera accessible sur `http://localhost:3000`

## 📦 Commandes disponibles

- `npm run start:dev` - Démarrer en mode développement avec hot-reload
- `npm run build` - Compiler le projet
- `npm run start:prod` - Démarrer en production
- `npm run prisma:generate` - Générer le client Prisma
- `npm run prisma:migrate` - Créer et appliquer les migrations
- `npm run prisma:studio` - Ouvrir Prisma Studio (interface graphique pour la BDD)
- `npm run test` - Lancer les tests
- `npm run lint` - Vérifier le code avec ESLint

## 🗄️ Base de données

### Modèles principaux

- **User** - Utilisateurs (clients, créateurs, agences)
- **Creator** - Profils de créateurs
- **Agency** - Agences gérant plusieurs créateurs
- **Content** - Photos et vidéos
- **Subscription** - Abonnements aux créateurs
- **Purchase** - Achats à l'unité
- **DownloadAuthorization** - Autorisations de téléchargement
- **Referral** - Système de parrainage
- **ReferralTransaction** - Transactions de parrainage
- **AgencyRevenueShare** - Répartition des revenus agence/créateur

### Accéder à la base de données

**Via Prisma Studio:**
```bash
npm run prisma:studio
```

**Via Docker:**
```bash
docker exec -it creator_platform_db psql -U creator_user -d creator_platform
```

## 🐳 Docker

### Démarrer tous les services
```bash
docker compose up -d
```

### Arrêter les services
```bash
docker compose down
```

### Voir les logs
```bash
docker compose logs -f backend
```

### Réinitialiser la base de données
```bash
docker compose down -v
docker compose up -d postgres
npm run prisma:migrate
```

## 🔧 Configuration

Les variables d'environnement sont définies dans `.env` (voir `.env.example` pour la structure).

Variables principales:
- `DATABASE_URL` - URL de connexion PostgreSQL
- `PORT` - Port du serveur (défaut: 3000)
- `JWT_SECRET` - Secret pour les tokens JWT
- `NODE_ENV` - Environnement (development/production)

## 📝 Structure du projet

```
src/
├── prisma/
│   └── prisma.service.ts    # Service Prisma
├── app.module.ts            # Module principal
└── main.ts                  # Point d'entrée

prisma/
└── schema.prisma            # Schéma de la base de données
```

## 🧪 Tests

```bash
# Tests unitaires
npm run test

# Tests e2e
npm run test:e2e

# Coverage
npm run test:cov
```
