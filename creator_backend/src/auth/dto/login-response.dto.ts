import { UserRole, Language } from '@prisma/client';

export class LoginResponseDto {
  accessToken: string;
  user: {
    id: string;
    username: string;
    firstName: string;
    lastName: string;
    role: UserRole;
    language?: Language;
    displayName?: string;
    avatarUrl?: string;
    isVerified: boolean;
    isBanned: boolean;
    createdAt: Date;
    updatedAt: Date;
  };
}
