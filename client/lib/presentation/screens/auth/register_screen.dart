import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/bloc/auth/auth_bloc.dart';
import 'package:creator_platform/domain/entities/user_entity.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final referralCodeController = TextEditingController();
  DateTime? birthDate;
  UserRole selectedRole = UserRole.client;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inscription')),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            if (state.user.role == UserRole.client) {
              context.go('/home');
            } else if (state.user.role == UserRole.creator) {
              context.go('/creator-dashboard');
            } else if (state.user.role == UserRole.agency) {
              context.go('/agency-dashboard');
            }
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: firstNameController,
                  decoration: const InputDecoration(
                    labelText: 'Prénom *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le prénom est obligatoire';
                    }
                    if (value.length > 50) {
                      return 'Le prénom ne peut pas dépasser 50 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: lastNameController,
                  decoration: const InputDecoration(
                    labelText: 'Nom *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le nom est obligatoire';
                    }
                    if (value.length > 50) {
                      return 'Le nom ne peut pas dépasser 50 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Nom d\'utilisateur *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le nom d\'utilisateur est obligatoire';
                    }
                    if (value.length < 3) {
                      return 'Le nom d\'utilisateur doit contenir au moins 3 caractères';
                    }
                    if (value.length > 30) {
                      return 'Le nom d\'utilisateur ne peut pas dépasser 30 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email *',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'L\'email est obligatoire';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Email invalide';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Mot de passe *',
                    border: OutlineInputBorder(),
                    helperText: 'Minimum 8 caractères',
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le mot de passe est obligatoire';
                    }
                    if (value.length < 8) {
                      return 'Le mot de passe doit contenir au moins 8 caractères';
                    }
                    if (value.length > 100) {
                      return 'Le mot de passe ne peut pas dépasser 100 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
                      helpText: 'Sélectionnez votre date de naissance',
                      errorFormatText: 'Vous devez être majeur (18 ans minimum)',
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: ColorScheme.light(
                              primary: Theme.of(context).colorScheme.primary,
                              onPrimary: Colors.white,
                              onSurface: Colors.black,
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (picked != null) {
                      setState(() {
                        birthDate = picked;
                      });
                    }
                  },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Date de naissance *',
                      border: const OutlineInputBorder(),
                      helperText: 'Vous devez être majeur (18 ans minimum)',
                      errorText: birthDate == null ? null : _validateBirthDate(birthDate!),
                    ),
                    child: Text(
                      birthDate == null
                          ? 'Sélectionnez votre date de naissance'
                          : '${birthDate!.day}/${birthDate!.month}/${birthDate!.year}',
                      style: TextStyle(
                        color: birthDate == null ? Colors.grey[600] : Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<UserRole>(
                  value: selectedRole,
                  decoration: const InputDecoration(
                    labelText: 'Type de compte *',
                    border: OutlineInputBorder(),
                  ),
                  items: UserRole.values.map((role) {
                    return DropdownMenuItem(
                      value: role,
                      child: Text(_getRoleLabel(role)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedRole = value);
                    }
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Le type de compte est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: referralCodeController,
                  decoration: const InputDecoration(
                    labelText: 'Code de parrainage (optionnel)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state is AuthLoading) {
                      return const CircularProgressIndicator();
                    }
                    return ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (birthDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Veuillez sélectionner votre date de naissance'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          
                          final ageError = _validateBirthDate(birthDate!);
                          if (ageError != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(ageError),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          
                          context.read<AuthBloc>().add(
                            RegisterRequested(
                              emailController.text.trim(),
                              passwordController.text,
                              usernameController.text.trim(),
                              selectedRole,
                              firstName: firstNameController.text.trim(),
                              lastName: lastNameController.text.trim(),
                              birthDate: birthDate!,
                              referralCode: referralCodeController.text.isEmpty
                                  ? null
                                  : referralCodeController.text.trim(),
                            ),
                          );
                        }
                      },
                      child: const Text('S\'inscrire'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  String _getRoleLabel(UserRole role) {
    switch (role) {
      case UserRole.client:
        return 'Client';
      case UserRole.creator:
        return 'Créateur';
      case UserRole.agency:
        return 'Agence';
    }
  }
  
  String? _validateBirthDate(DateTime date) {
    final today = DateTime.now();
    int age = today.year - date.year;
    final monthDiff = today.month - date.month;
    final dayDiff = today.day - date.day;
    
    if (monthDiff < 0 || (monthDiff == 0 && dayDiff < 0)) {
      age--;
    }
    
    if (age < 18) {
      return 'Vous devez être majeur (18 ans minimum) pour vous inscrire';
    }
    
    return null;
  }
}

