# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Creator Platform is a mobile and web application for premium content creators to sell photos and videos with advanced protection features. The project consists of:
- **Flutter client** (`client/`) - iOS/Android mobile app and web dashboard
- **NestJS backend** (`creator_backend/`) - REST API with Prisma ORM and PostgreSQL

## Backend (creator_backend/)

### Development Commands

```bash
# Start development environment
cd creator_backend
docker compose up -d postgres        # Start PostgreSQL only
npm install
npm run prisma:generate              # Generate Prisma client
npm run prisma:migrate               # Run migrations
npm run start:dev                    # Start backend with hot-reload

# Full stack with Docker
docker compose up -d                 # Start both backend and database

# Database management
npm run prisma:studio                # Open Prisma Studio GUI
docker exec -it creator_platform_db psql -U creator_user -d creator_platform

# Testing
npm run test                         # Unit tests
npm run test:e2e                     # E2E tests
npm run test:cov                     # Coverage report

# Code quality
npm run lint                         # ESLint check
npm run format                       # Prettier formatting

# Production
npm run build
npm run start:prod
```

### Architecture

NestJS modular architecture with the following modules:
- `PrismaModule` - Database service (global)
- `AuthModule` - Authentication and authorization
- `UsersModule` - User management (CLIENT, CREATOR, AGENCY roles)
- `CreatorsModule` - Creator profiles and content
- `ModerationModule` - Content and user moderation

Key files:
- `src/app.module.ts` - Main application module
- `src/prisma/prisma.service.ts` - Prisma database service
- `prisma/schema.prisma` - Database schema definition
- `src/main.ts` - Application entry point

### Database Schema

Core models in Prisma schema:
- **User** - Base user entity with role (CLIENT/CREATOR/AGENCY), includes moderation fields (isBanned, banReason, bannedUntil)
- **Creator** - Creator profiles with subscription/pay-per-view pricing, agency relationship
- **Agency** - Agencies managing multiple creators with revenue sharing
- **Content** - Media content (IMAGE/VIDEO) with access types (FREE/SUBSCRIPTION/PAY_PER_VIEW)
- **Subscription** - User subscriptions to creators (Stripe integration)
- **Purchase** - Individual content purchases
- **DownloadAuthorization** - Tracks download permissions for watermarked content
- **Referral** - Referral code system with commission tracking
- **AgencyRevenueShare** - Custom revenue splits between agencies and creators

## Flutter Client (client/)

### Development Commands

```bash
cd client

# Setup
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs

# Run
flutter run                          # Mobile (iOS/Android)
flutter run -d chrome                # Web dashboard

# Code generation
flutter pub run build_runner build --delete-conflicting-outputs
flutter pub run build_runner watch --delete-conflicting-outputs  # Watch mode
```

### Clean Architecture

The Flutter app follows clean architecture with strict separation:

```
lib/
├── core/              # Cross-cutting concerns
│   ├── config/        # App configuration
│   ├── di/            # Dependency injection (GetIt)
│   ├── router/        # Navigation (GoRouter)
│   ├── security/      # Screenshot protection, watermarking
│   └── theme/         # App theming
├── data/              # Data layer
│   ├── datasources/
│   │   └── remote/    # API clients (Retrofit + Dio)
│   └── repositories/  # Repository implementations
├── domain/            # Business logic layer
│   ├── entities/      # Domain models
│   └── repositories/  # Repository interfaces
└── presentation/      # UI layer
    ├── bloc/          # State management (BLoC pattern)
    │   ├── auth/
    │   ├── creator/
    │   ├── agency/
    │   ├── content/
    │   └── referral/
    └── screens/       # UI screens
        ├── auth/
        ├── mobile/    # Mobile-specific screens (iOS/Android)
        └── desktop/   # Desktop screens (Windows/macOS/Web dashboards)
```

**Data flow**: UI → BLoC (Events/States) → Repository Interface → Repository Implementation → API Service → Backend

### Navigation & Routing

The app uses **GoRouter** for declarative routing with authentication guards and role-based redirects.

**Complete routing documentation**: See `client/ROUTING.md` for:
- Route structure and organization
- Authentication flow and automatic redirects
- Navigation patterns (context.go, context.push, etc.)
- How to add new routes
- Examples and best practices

**Key router features**:
- Global redirect logic based on authentication state
- Role-based routing (CLIENT → /home, CREATOR → /creator-dashboard, AGENCY → /agency-dashboard)
- Nested routes for dashboards
- URL parameters for dynamic content
- Reactive updates with AuthBloc integration
- **No page transitions** - Uses `NoTransitionPage` for instant navigation (better UX on desktop)

**Router configuration**: `lib/core/router/app_router.dart`

### Key Technologies

- **State Management**: BLoC pattern with flutter_bloc
- **Navigation**: GoRouter for declarative routing (see `client/ROUTING.md` for detailed documentation)
- **Network**: Dio + Retrofit for type-safe API calls
- **Local Storage**: Hive for offline data, flutter_secure_storage for credentials
- **Payments**: flutter_stripe for Stripe integration
- **Security**: flutter_windowmanager for screenshot protection (mobile only)
- **Media**: image_picker, video_player, cached_network_image
- **i18n**: flutter_localizations with ARB files for multi-language support

### Platform-Specific Features

**Mobile (iOS/Android)**:
- Native screenshot protection with automatic blur
- Watermarking with EXIF metadata (User ID, email hash, content ID, download date)
- Touch-optimized UI

**Desktop (Windows/macOS/Web)**:
- Creator and agency dashboards with NavigationRail
- Limited screenshot protection (detection-based)
- Responsive design for large screens

### Internationalization (i18n)

The app supports 5 languages matching the backend's `Language` enum:
- **French (FR)** - Default language, targeting French market first
- **English (EN)** - International expansion
- **Spanish (ES)** - European market
- **German (DE)** - European market
- **Italian (IT)** - European market

**Translation files**: Located in `lib/l10n/app_*.arb` (ARB format)

**Usage in code**:
```dart
import 'package:creator_platform/core/config/l10n_helper.dart';

// In a Widget
final l10n = context.l10n;
Text(l10n.auth_login)
Text(l10n.creator_price_per_month('29.99'))

// Get current locale
final locale = context.currentLocale;
```

**After modifying ARB files**:
```bash
flutter gen-l10n  # Regenerate localization files
```

**Configuration files**:
- `l10n.yaml` - Localization generation config
- `lib/core/config/locale_config.dart` - Locale mappings and helpers
- `lib/core/config/l10n_helper.dart` - Extension methods for easy access

## User Roles & Permissions

**CLIENT**:
- Browse creator profiles
- Subscribe to creators or purchase individual content
- Request download authorization from creators

**CREATOR**:
- Manage content uploads via web dashboard
- Set subscription/pay-per-view pricing
- Authorize downloads with watermarking
- Private profiles requiring subscription validation
- Analytics and revenue tracking

**AGENCY**:
- Manage multiple creators
- Configure revenue sharing (default 30%, customizable per creator)
- Consolidated analytics across all managed creators

## Security Features

- **Screenshot Protection**: Automatic blur on screenshot attempt (mobile)
- **Watermarking**: Visible user ID + email hash embedded in downloaded images
- **EXIF Metadata**: Traceability data embedded in all downloads
- **Moderation System**: User banning with reason and duration tracking

## Monetization

- **Subscriptions**: Monthly/annual with Stripe integration
- **Pay-per-view**: Individual content purchases
- **Referral System**: 10% commission on subscriptions, 5% on purchases
- **Agency Revenue Share**: Configurable split between agency and creator

## Important Notes

- The Flutter app uses code generation for Retrofit, JSON serialization, and Hive - always run `build_runner` after model changes
- Backend requires PostgreSQL via Docker - do not attempt local PostgreSQL setup
- Prisma migrations must be generated before starting the backend
- Environment variables are required - copy `.env.example` to `.env` in backend directory
