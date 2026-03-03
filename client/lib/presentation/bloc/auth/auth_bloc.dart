import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:creator_platform/domain/entities/user_entity.dart';
import 'package:creator_platform/domain/repositories/auth_repository.dart';

// Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();
  
  @override
  List<Object?> get props => [];
}

class CheckAuthStatus extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  
  const LoginRequested(this.email, this.password);
  
  @override
  List<Object?> get props => [email, password];
}

class RegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String username;
  final UserRole role;
  final String firstName;
  final String lastName;
  final DateTime birthDate;
  final String? referralCode;
  
  const RegisterRequested(
    this.email,
    this.password,
    this.username,
    this.role, {
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    this.referralCode,
  });
  
  @override
  List<Object?> get props => [email, password, username, role, firstName, lastName, birthDate, referralCode];
}

class LogoutRequested extends AuthEvent {}

// States
abstract class AuthState extends Equatable {
  const AuthState();
  
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserEntity user;
  
  const AuthAuthenticated(this.user);
  
  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  
  const AuthError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;
  
  AuthBloc(this.repository) : super(AuthInitial()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }
  
  Future<void> _onCheckAuthStatus(CheckAuthStatus event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      // Timeout de 3 secondes pour éviter de bloquer le démarrage
      final user = await repository.getCurrentUser()
          .timeout(
            const Duration(seconds: 3),
            onTimeout: () {
              print('⏱️ [AUTH] Timeout lors de la vérification d\'authentification');
              return null;
            },
          );
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      print('⚠️ [AUTH] Erreur lors de la vérification d\'authentification: $e');
      emit(AuthUnauthenticated());
    }
  }
  
  Future<void> _onLoginRequested(LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await repository.login(event.email, event.password);
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
  
  Future<void> _onRegisterRequested(RegisterRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      print('🔄 [AUTH BLOC] Début de l\'inscription');
      print('   Email: ${event.email}');
      print('   Username: ${event.username}');
      print('   Role: ${event.role}');
      print('   FirstName: ${event.firstName}');
      print('   LastName: ${event.lastName}');
      print('   BirthDate: ${event.birthDate}');
      
      final user = await repository.register(
        event.email,
        event.password,
        event.username,
        event.role,
        firstName: event.firstName,
        lastName: event.lastName,
        birthDate: event.birthDate,
      );
      
      print('✅ [AUTH BLOC] Inscription réussie, utilisateur créé: ${user.id}');
      
      // Appliquer le code de parrainage si fourni
      if (event.referralCode != null) {
        print('🎁 [AUTH BLOC] Code de parrainage fourni: ${event.referralCode}');
        // TODO: Appliquer le code via ReferralRepository
      }
      
      emit(AuthAuthenticated(user));
    } catch (e, stackTrace) {
      print('❌ [AUTH BLOC] Erreur lors de l\'inscription:');
      print('   Erreur: $e');
      print('   StackTrace: $stackTrace');
      emit(AuthError(e.toString()));
    }
  }
  
  Future<void> _onLogoutRequested(LogoutRequested event, Emitter<AuthState> emit) async {
    try {
      await repository.logout();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}

