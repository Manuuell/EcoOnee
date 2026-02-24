import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../application/providers/auth_provider.dart';
import '../../domain/models/user.dart';

/// Pantalla de inicio de sesión
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      await ref.read(authStateProvider.notifier).login(
            _emailController.text.trim(),
            _passwordController.text,
          );

      if (mounted) {
        final user = ref.read(currentUserProvider);
        if (user != null) {
          _navigateToHome(user.role);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al iniciar sesión: ${e.toString()}'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  void _navigateToHome(UserRole role) {
    switch (role) {
      case UserRole.citizen:
        context.go(AppRoutes.homeCitizen);
        break;
      case UserRole.operator:
        context.go(AppRoutes.homeOperator);
        break;
      case UserRole.admin:
        context.go(AppRoutes.homeAdmin);
        break;
      case UserRole.commerce:
        context.go(AppRoutes.homeCommerce);
        break;
    }
  }

  Future<void> _quickLogin(UserRole role) async {
    String email;
    switch (role) {
      case UserRole.citizen:
        email = 'citizen@ecoone.com';
        break;
      case UserRole.operator:
        email = 'operator@ecoone.com';
        break;
      case UserRole.admin:
        email = 'admin@ecoone.com';
        break;
      case UserRole.commerce:
        email = 'commerce@ecoone.com';
        break;
    }

    try {
      await ref.read(authStateProvider.notifier).login(email, 'password123');
      if (mounted) {
        final user = ref.read(currentUserProvider);
        if (user != null) {
          _navigateToHome(user.role);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al iniciar sesión: ${e.toString()}'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Iniciar Sesión - Modo Pruebas'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              Text(
                'Bienvenido a EcoOne',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange),
                ),
                child: const Text(
                  'Modo Pruebas: Acceso rápido sin correo',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
              // Botones de acceso rápido
              _buildQuickLoginButton(
                context,
                'Ciudadano',
                Icons.person,
                Colors.green,
                () => _quickLogin(UserRole.citizen),
                authState.isLoading,
              ),
              const SizedBox(height: 12),
              _buildQuickLoginButton(
                context,
                'Operador',
                Icons.recycling,
                Colors.blue,
                () => _quickLogin(UserRole.operator),
                authState.isLoading,
              ),
              const SizedBox(height: 12),
              _buildQuickLoginButton(
                context,
                'Administrador',
                Icons.admin_panel_settings,
                Colors.purple,
                () => _quickLogin(UserRole.admin),
                authState.isLoading,
              ),
              const SizedBox(height: 12),
              _buildQuickLoginButton(
                context,
                'Comercio',
                Icons.store,
                Colors.orange,
                () => _quickLogin(UserRole.commerce),
                authState.isLoading,
              ),
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 16),
              // Formulario de login tradicional (oculto por defecto)
              ExpansionTile(
                title: const Text('Acceso con correo (Oculto en pruebas)'),
                initiallyExpanded: false,
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.email,
                          enabled: !authState.isLoading,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            labelText: 'Contraseña',
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          obscureText: _obscurePassword,
                          validator: Validators.password,
                          enabled: !authState.isLoading,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: authState.isLoading ? null : _handleLogin,
                          child: authState.isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Text('Iniciar Sesión'),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => context.push(AppRoutes.register),
                          child: const Text('¿No tienes cuenta? Regístrate'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickLoginButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
    bool isLoading,
  ) {
    return ElevatedButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

