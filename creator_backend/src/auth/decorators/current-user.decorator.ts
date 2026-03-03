import { createParamDecorator, ExecutionContext } from '@nestjs/common';

/**
 * Décorateur pour obtenir l'utilisateur actuel depuis la requête
 * Utilisation: @CurrentUser() user: User
 */
export const CurrentUser = createParamDecorator(
  (data: unknown, ctx: ExecutionContext) => {
    const request = ctx.switchToHttp().getRequest();
    return request.user;
  },
);
