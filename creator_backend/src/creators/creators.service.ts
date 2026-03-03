import { Injectable } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';

@Injectable()
export class CreatorsService {
    constructor(private readonly prisma: PrismaService) {}

    async getCreator(creatorId: string) {
        const creator = await this.prisma.creator.findUnique({
            where: { id: creatorId },
            include: {
                user: {
                    select: {
                        id: true,
                        username: true,
                        displayName: true,
                        avatarUrl: true,
                        isVerified: true,
                        createdAt: true,
                    },
                },
            },
        });

        if (!creator) {
            return null;
        }

        return {
            id: creator.id,
            userId: creator.userId,
            username: creator.username,
            displayName: creator.displayName,
            bio: creator.bio,
            avatarUrl: creator.avatarUrl,
            coverImageUrl: creator.coverImageUrl,
            isPrivate: creator.isPrivate,
            followerCount: creator.followerCount,
            followingCount: creator.followingCount,
            contentCount: creator.contentCount,
            isVerified: creator.isVerified,
            categoryTags: creator.categoryTags,
            subscriptionPrice: creator.subscriptionPrice,
            hasSubscription: creator.hasSubscription,
            payPerContentPrice: creator.payPerContentPrice,
            agencyId: creator.agencyId,
            agencyRevenueShare: creator.agencyRevenueShare,
            createdAt: creator.createdAt,
        };
    }

    async getFeaturedCreators() {
        const creators = await this.prisma.creator.findMany({
            where: {
                isPrivate: false,
            },
            orderBy: {
                followerCount: 'desc',
            },
            take: 20,
            include: {
                user: {
                    select: {
                        id: true,
                        username: true,
                        displayName: true,
                        avatarUrl: true,
                        isVerified: true,
                        createdAt: true,
                    },
                },
            },
        });

        return creators.map(creator => ({
            id: creator.id,
            userId: creator.userId,
            username: creator.username,
            displayName: creator.displayName,
            bio: creator.bio,
            avatarUrl: creator.avatarUrl,
            coverImageUrl: creator.coverImageUrl,
            isPrivate: creator.isPrivate,
            followerCount: creator.followerCount,
            followingCount: creator.followingCount,
            contentCount: creator.contentCount,
            isVerified: creator.isVerified,
            categoryTags: creator.categoryTags,
            subscriptionPrice: creator.subscriptionPrice,
            hasSubscription: creator.hasSubscription,
            payPerContentPrice: creator.payPerContentPrice,
            agencyId: creator.agencyId,
            agencyRevenueShare: creator.agencyRevenueShare,
            createdAt: creator.createdAt,
        }));
    }

    async searchCreatorsByUsername(username: string) {
        // Recherche par correspondance partielle (case-insensitive)
        // Utilisation de Prisma avec mode 'insensitive' pour PostgreSQL
        const creators = await this.prisma.creator.findMany({
            where: {
                username: {
                    contains: username,
                    mode: 'insensitive',
                },
                isPrivate: false,
            },
            orderBy: {
                followerCount: 'desc',
            },
            take: 20,
            include: {
                user: {
                    select: {
                        id: true,
                        username: true,
                        displayName: true,
                        avatarUrl: true,
                        isVerified: true,
                        createdAt: true,
                    },
                },
            },
        });

        // Trier pour mettre les correspondances exactes en premier
        const sortedCreators = creators.sort((a, b) => {
            const aExact = a.username.toLowerCase() === username.toLowerCase();
            const bExact = b.username.toLowerCase() === username.toLowerCase();
            
            if (aExact && !bExact) return -1;
            if (!aExact && bExact) return 1;
            
            // Si les deux sont exacts ou les deux ne le sont pas, trier par followerCount
            return b.followerCount - a.followerCount;
        });

        return sortedCreators.map(creator => ({
            id: creator.id,
            userId: creator.userId,
            username: creator.username,
            displayName: creator.displayName,
            bio: creator.bio,
            avatarUrl: creator.avatarUrl,
            coverImageUrl: creator.coverImageUrl,
            isPrivate: creator.isPrivate,
            followerCount: creator.followerCount,
            followingCount: creator.followingCount,
            contentCount: creator.contentCount,
            isVerified: creator.isVerified,
            categoryTags: creator.categoryTags,
            subscriptionPrice: creator.subscriptionPrice,
            hasSubscription: creator.hasSubscription,
            payPerContentPrice: creator.payPerContentPrice,
            agencyId: creator.agencyId,
            agencyRevenueShare: creator.agencyRevenueShare,
            createdAt: creator.createdAt,
        }));
    }
}

