import { Injectable, ConflictException, BadRequestException } from '@nestjs/common';
import { Gender, Language, Prisma, UserRole } from '@prisma/client';
import { createHash } from 'crypto';
import { PrismaService } from 'src/prisma/prisma.service';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UsersService {
    constructor(private readonly prisma: PrismaService) {}

    /**
     * Crée un utilisateur de manière sécurisée
     * Champs minimaux requis : email, password, username, userRole
     */
    async createUser(
        email: string,
        passwordHash: string,
        username: string,
        userRole: UserRole,
        options?: {
            firstName?: string;
            lastName?: string;
            birthDate?: Date;
            gender?: Gender;
            language?: Language;
        }
    ) {
        // Vérifier que l'email n'existe pas déjà
        const existingUserByEmail = await this.getUserByEmail(email);
        if (existingUserByEmail) {
            throw new ConflictException('Cet email est déjà utilisé');
        }

        // Vérifier que le username n'existe pas déjà
        const existingUserByUsername = await this.prisma.user.findUnique({
            where: { username },
        });
        if (existingUserByUsername) {
            throw new ConflictException('Ce nom d\'utilisateur est déjà pris');
        }

        // Validation des champs obligatoires
        if (!options?.firstName || !options?.lastName || !options?.birthDate) {
            throw new BadRequestException('Le prénom, le nom et la date de naissance sont obligatoires');
        }

        // Vérifier que l'utilisateur est majeur (18 ans minimum)
        const today = new Date();
        const birthDate = new Date(options.birthDate);
        const age = today.getFullYear() - birthDate.getFullYear();
        const monthDiff = today.getMonth() - birthDate.getMonth();
        const dayDiff = today.getDate() - birthDate.getDate();
        
        let actualAge = age;
        if (monthDiff < 0 || (monthDiff === 0 && dayDiff < 0)) {
            actualAge--;
        }
        
        if (actualAge < 18) {
            throw new BadRequestException('Vous devez être majeur (18 ans minimum) pour vous inscrire');
        }

        // Hash de l'email pour la confidentialité
        const hashEmail = createHash('sha256').update(email.toLowerCase().trim()).digest('hex');

        const firstName = options.firstName;
        const lastName = options.lastName;
        const language = options?.language || Language.FR;

        try {
            const user = await this.prisma.user.create({
                data: {
                    hashEmail,
                    passwordHash,
                    username,
                    firstName,
                    lastName,
                    birthDate,
                    role: userRole,
                    language,
                    gender: options?.gender,
                },
                select: {
                    id: true,
                    username: true,
                    firstName: true,
                    lastName: true,
                    role: true,
                    language: true,
                    createdAt: true,
                    // Ne jamais retourner le hashEmail ou passwordHash
                },
            });
            return user;
        } catch (error) {
            if (error.code === 'P2002') {
                // Erreur de contrainte unique Prisma
                throw new ConflictException('Un utilisateur avec ces informations existe déjà');
            }
            throw new BadRequestException('Erreur lors de la création de l\'utilisateur');
        }
    }

    async getUser(userId: string) {
        const user = await this.prisma.user.findUnique({
            where: { id: userId },
        });
        return user;
    }

    async updateUser(userId: string, data: Prisma.UserUpdateInput) {
        const user = await this.prisma.user.update({
            where: { id: userId },
            data: data,
        });
        return user;
    }

    async deleteUser(userId: string) {
        const user = await this.prisma.user.delete({
            where: { id: userId },
        });
        return user;
    }
    async getUserByEmail(email: string) {
        const hashEmail = createHash('sha256').update(email.toLowerCase().trim()).digest('hex');
        const user = await this.prisma.user.findUnique({
            where: { hashEmail: hashEmail },
        });
        return user;
    }

    async getUserByUsername(username: string) {
        const user = await this.prisma.user.findUnique({
            where: { username },
        });
        return user;
    }
}
