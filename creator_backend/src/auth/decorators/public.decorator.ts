import { SetMetadata } from '@nestjs/common';

/**
 * Décorateur pour marquer une route comme publique (pas besoin d'authentification)
 * Utilisation: @Public()
 */
export const Public = () => SetMetadata('isPublic', true);
