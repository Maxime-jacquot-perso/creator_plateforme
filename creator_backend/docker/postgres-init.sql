-- Script d'initialisation PostgreSQL
-- Donne toutes les permissions nécessaires à l'utilisateur creator_user

GRANT ALL PRIVILEGES ON DATABASE creator_platform TO creator_user;
\c creator_platform
GRANT ALL ON SCHEMA public TO creator_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO creator_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO creator_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO creator_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO creator_user;

