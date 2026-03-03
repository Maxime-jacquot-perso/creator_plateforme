import { Controller, Post, Body, HttpCode, HttpStatus, Get, UseGuards } from '@nestjs/common';
import { AuthService } from './auth.service';
import { RegisterDto } from './dto/register.dto';
import { LoginDto } from './dto/login.dto';
import { Public } from './decorators/public.decorator';
import { CurrentUser } from './decorators/current-user.decorator';
import { JwtAuthGuard } from './guards/jwt-auth.guard';

@Controller('auth')
@UseGuards(JwtAuthGuard) // Protéger toutes les routes par défaut
export class AuthController {
    constructor(private readonly authService: AuthService) {}

    @Public() // Route publique
    @Post('login')
    @HttpCode(HttpStatus.OK)
    async login(@Body() loginDto: LoginDto) {
        return this.authService.login(loginDto.email, loginDto.password);
    }

    @Public() // Route publique
    @Post('register')
    @HttpCode(HttpStatus.CREATED)
    async register(@Body() registerDto: RegisterDto) {
        return this.authService.register(
            registerDto.email,
            registerDto.password,
            registerDto.username,
            registerDto.userRole,
            {
                firstName: registerDto.firstName,
                lastName: registerDto.lastName,
                birthDate: new Date(registerDto.birthDate),
            }
        );
    }

    @Public() // Route publique pour le logout côté client
    @Post('logout')
    @HttpCode(HttpStatus.OK)
    async logout() {
        return this.authService.logout();
    }

    /**
     * Récupère l'utilisateur actuellement connecté
     * Protégé par JWT (nécessite le header: Authorization: Bearer <token>)
     */
    @Get('me')
    @HttpCode(HttpStatus.OK)
    async getCurrentUser(@CurrentUser() user: any) {
        // L'utilisateur est déjà récupéré et validé par le JwtStrategy
        return user;
    }
}
