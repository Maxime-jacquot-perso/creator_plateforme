import { Injectable, UnauthorizedException, BadRequestException, NotFoundException } from '@nestjs/common';
import { UserRole, Gender, Language } from '@prisma/client';
import { JwtService } from '@nestjs/jwt';
import { ConfigService } from '@nestjs/config';
import { PrismaService } from 'src/prisma/prisma.service';
import { UsersService } from 'src/users/users.service';
import * as bcrypt from 'bcrypt';

@Injectable()
export class AuthService {
    private readonly SALT_ROUNDS = 12; // Niveau de sécurité élevé pour bcrypt

    constructor(
        private readonly prisma: PrismaService,
        private readonly usersService: UsersService,
        private readonly jwtService: JwtService,
        private readonly configService: ConfigService,
    ) {}

    /**
     * Authentifie un utilisateur avec email et mot de passe
     * Retourne un JWT token et les informations utilisateur
     */
    async login(email: string, password: string) {
        if (!email || !password) {
            throw new BadRequestException('Email et mot de passe sont requis');
        }

        const user = await this.usersService.getUserByEmail(email);
        if (!user) {
            // Ne pas révéler si l'email existe ou non (sécurité)
            throw new UnauthorizedException('Identifiants invalides');
        }

        // Vérifier si l'utilisateur est banni
        if (user.isBanned) {
            throw new UnauthorizedException('Votre compte a été banni');
        }

        // Vérifier le mot de passe avec bcrypt
        if (!user.passwordHash) {
            throw new UnauthorizedException('Identifiants invalides');
        }

        const isPasswordValid = await bcrypt.compare(password, user.passwordHash);
        if (!isPasswordValid) {
            throw new UnauthorizedException('Identifiants invalides');
        }

        // Générer le JWT token
        const accessToken = await this.generateAccessToken(user.id, user.hashEmail, user.role);

        // Retourner l'utilisateur sans informations sensibles + le token
        const { passwordHash, hashEmail, ...userWithoutSensitiveData } = user;
        return {
            accessToken,
            user: userWithoutSensitiveData,
        };
    }

    /**
     * Génère un JWT access token
     */
    private async generateAccessToken(userId: string, email: string, role: UserRole): Promise<string> {
        const payload = {
            sub: userId,
            email,
            role: role.toString(),
        };

        const expiresIn = this.configService.get<string>('JWT_EXPIRES_IN', '7d');
        return this.jwtService.sign(payload);
    }

    /**
     * Inscription sécurisée avec validation de l'âge
     * Champs requis : email, password, username, userRole, firstName, lastName, birthDate
     */
    async register(
        email: string,
        password: string,
        username: string,
        userRole: UserRole,
        options: {
            firstName: string;
            lastName: string;
            birthDate: Date;
            gender?: Gender;
            language?: Language;
        }
    ) {
        // Validation basique
        if (!email || !password || !username || !userRole) {
            throw new BadRequestException('Email, mot de passe, nom d\'utilisateur et rôle sont requis');
        }

        // Validation des champs obligatoires
        if (!options.firstName || !options.lastName || !options.birthDate) {
            throw new BadRequestException('Le prénom, le nom et la date de naissance sont obligatoires');
        }

        // Vérifier que l'utilisateur n'existe pas déjà
        const existingUser = await this.usersService.getUserByEmail(email);
        if (existingUser) {
            throw new BadRequestException('Cet email est déjà utilisé');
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

        // Hashage sécurisé du mot de passe avec bcrypt
        const passwordHash = await bcrypt.hash(password, this.SALT_ROUNDS);

        // Créer l'utilisateur
        const user = await this.usersService.createUser(
            email,
            passwordHash,
            username,
            userRole,
            options
        );

        return user;
    }

    async logout() {
        // Pour l'instant, la déconnexion est gérée côté client
        // On peut ajouter ici la logique pour invalider les tokens JWT si nécessaire
        return { message: 'Logged out successfully' };
    }

    async getCurrentUser(userId: string) {
        const user = await this.prisma.user.findUnique({
            where: { id: userId },
        });
        return user;
    }

    async modifierRole(userId: string, role: UserRole) {
        const user = await this.prisma.user.update({
            where: { id: userId },
            data: { role },
        });
        return user;
    }

    async deleteUser(userId: string) {
        const user = await this.prisma.user.delete({
            where: { id: userId },
        });
        return user;
    }

    async getUser(userId: string) {
        const user = await this.prisma.user.findUnique({
            where: { id: userId },
        });
        return user;
    }
}
