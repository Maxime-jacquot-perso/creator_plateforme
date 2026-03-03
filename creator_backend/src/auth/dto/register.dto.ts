import { IsEmail, IsString, MinLength, MaxLength, IsEnum, IsDateString, registerDecorator, ValidationOptions, ValidationArguments } from 'class-validator';
import { UserRole } from '@prisma/client';

// Validateur personnalisé pour vérifier que l'utilisateur est majeur (18 ans minimum)
function IsAdult(validationOptions?: ValidationOptions) {
  return function (object: Object, propertyName: string) {
    registerDecorator({
      name: 'isAdult',
      target: object.constructor,
      propertyName: propertyName,
      constraints: [],
      options: validationOptions,
      validator: {
        validate(value: any, args: ValidationArguments) {
          if (!value) return false;
          const birthDate = new Date(value);
          if (isNaN(birthDate.getTime())) return false;
          
          const today = new Date();
          const age = today.getFullYear() - birthDate.getFullYear();
          const monthDiff = today.getMonth() - birthDate.getMonth();
          const dayDiff = today.getDate() - birthDate.getDate();
          
          // Calcul précis de l'âge
          let actualAge = age;
          if (monthDiff < 0 || (monthDiff === 0 && dayDiff < 0)) {
            actualAge--;
          }
          
          return actualAge >= 18;
        },
        defaultMessage(args: ValidationArguments) {
          return 'Vous devez être majeur (18 ans minimum) pour vous inscrire';
        },
      },
    });
  };
}

export class RegisterDto {
  @IsEmail({}, { message: 'Email invalide' })
  email: string;

  @IsString()
  @MinLength(8, { message: 'Le mot de passe doit contenir au moins 8 caractères' })
  @MaxLength(100, { message: 'Le mot de passe ne peut pas dépasser 100 caractères' })
  password: string;

  @IsString()
  @MinLength(3, { message: 'Le nom d\'utilisateur doit contenir au moins 3 caractères' })
  @MaxLength(30, { message: 'Le nom d\'utilisateur ne peut pas dépasser 30 caractères' })
  username: string;

  @IsEnum(UserRole, { message: 'Le rôle doit être CLIENT, CREATOR ou AGENCY' })
  userRole: UserRole;

  // Champs obligatoires
  @IsString({ message: 'Le prénom est obligatoire' })
  @MinLength(1, { message: 'Le prénom ne peut pas être vide' })
  @MaxLength(50, { message: 'Le prénom ne peut pas dépasser 50 caractères' })
  firstName: string;

  @IsString({ message: 'Le nom est obligatoire' })
  @MinLength(1, { message: 'Le nom ne peut pas être vide' })
  @MaxLength(50, { message: 'Le nom ne peut pas dépasser 50 caractères' })
  lastName: string;

  @IsDateString({}, { message: 'La date de naissance doit être une date valide (format: YYYY-MM-DD)' })
  @IsAdult({ message: 'Vous devez être majeur (18 ans minimum) pour vous inscrire' })
  birthDate: string;
}

