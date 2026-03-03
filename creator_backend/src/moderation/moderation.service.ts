import { Injectable } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';

@Injectable()
export class ModerationService {
    constructor(private readonly prisma: PrismaService) {}

    async banUser(userId: string, reason: string, bannedBy: string, bannedUntil?: Date) {
        const user = await this.prisma.user.update({
            where: { id: userId },
            data: {
                isBanned: true,
                banReason: reason,
                bannedAt: new Date(),
                bannedBy: bannedBy,
                bannedUntil: bannedUntil || new Date(Date.now() + 1000 * 60 * 60 * 24 * 30), // 30 jours par défaut
            },
        });
        return user;
    }

    async unbanUser(userId: string) {
        const user = await this.prisma.user.update({
            where: { id: userId },
            data: {
                isBanned: false,
                banReason: null,
                bannedAt: null,
                bannedBy: null,
                bannedUntil: null,
            },
        });
        return user;
    }

    async getBannedUsers() {
        const users = await this.prisma.user.findMany({
            where: { isBanned: true },
        });
        return users;
    }

    async isUserBanned(userId: string): Promise<boolean> {
        const user = await this.prisma.user.findUnique({
            where: { id: userId },
            select: { isBanned: true, bannedUntil: true },
        });

        if (!user || !user.isBanned) {
            return false;
        }

        // Vérifier si le ban a expiré
        if (user.bannedUntil && user.bannedUntil < new Date()) {
            // Auto-unban si le ban a expiré
            await this.unbanUser(userId);
            return false;
        }

        return true;
    }
}

