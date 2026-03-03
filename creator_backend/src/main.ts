import { NestFactory } from '@nestjs/core';
import { ValidationPipe } from '@nestjs/common';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  
  // Configuration CORS pour autoriser les requêtes depuis le frontend
  const isDevelopment = process.env.NODE_ENV !== 'production';
  const allowedOrigins = process.env.ALLOWED_ORIGINS 
    ? process.env.ALLOWED_ORIGINS.split(',').map(origin => origin.trim())
    : ['http://localhost:58787', 'http://localhost:3000', 'http://127.0.0.1:58787'];
  
  app.enableCors({
    origin: (origin, callback) => {
      // En développement, autoriser toutes les origines locales (localhost, 127.0.0.1, et IPs locales)
      if (isDevelopment) {
        if (!origin || 
            origin.includes('localhost') || 
            origin.includes('127.0.0.1') ||
            origin.includes('0.0.0.0') ||
            // Autoriser les IPs locales (192.168.x.x, 10.x.x.x, 172.16-31.x.x)
            /^https?:\/\/(192\.168\.|10\.|172\.(1[6-9]|2[0-9]|3[01])\.)/.test(origin || '')) {
          callback(null, true);
          return;
        }
      }
      
      // Vérifier contre la liste autorisée
      if (origin && allowedOrigins.includes(origin)) {
        callback(null, true);
      } else if (!origin) {
        // Autoriser les requêtes sans origin (ex: Postman, curl, etc.)
        callback(null, true);
      } else {
        callback(new Error('Not allowed by CORS'));
      }
    },
    methods: ['GET', 'POST', 'PUT', 'DELETE', 'PATCH', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization', 'Accept', 'X-Requested-With'],
    exposedHeaders: ['Content-Range', 'X-Content-Range'],
    credentials: true, // Permet l'envoi de cookies/credentials
    preflightContinue: false,
    optionsSuccessStatus: 204,
    maxAge: 86400, // Cache les prérequêtes OPTIONS pendant 24h
  });
  
  // Activation de la validation globale pour sécuriser toutes les requêtes
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true, // Supprime les propriétés non définies dans le DTO
      forbidNonWhitelisted: true, // Rejette les requêtes avec des propriétés non autorisées
      transform: true, // Transforme automatiquement les types
      transformOptions: {
        enableImplicitConversion: true, // Conversion automatique des types
      },
    })
  );

  const port = process.env.PORT ?? 3000;
  // Écouter sur toutes les interfaces (0.0.0.0) pour permettre les connexions depuis d'autres appareils
  await app.listen(port, '0.0.0.0');
  console.log(`Application is running on: http://0.0.0.0:${port}`);
  console.log(`Accessible from network at: http://<your-ip>:${port}`);
}
bootstrap();
