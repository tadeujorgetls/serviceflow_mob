import 'package:flutter/material.dart';

import '../../core/services/auth_service.dart';
import '../../core/theme/app_colors.dart';
import '../../routes/app_routes.dart';
import '../../shared/widgets/buttons/custom_primary_button.dart';
import '../../shared/widgets/forms/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController(text: 'demo@serviceflow.com');
  final _passwordController = TextEditingController(text: '123456');
  final _confirmPasswordController = TextEditingController();

  bool _loading = false;
  bool _registerMode = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _loading = true);
    try {
      await AuthService().login(_emailController.text, _passwordController.text);
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.home);
    } catch (error) {
      _showMessage(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _register() async {
    setState(() => _loading = true);
    try {
      final authenticated = await AuthService().register(
        nome: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
      );

      if (!mounted) return;
      _showMessage('Cadastro realizado com sucesso.');
      if (authenticated) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else {
        setState(() {
          _registerMode = false;
          _passwordController.clear();
          _confirmPasswordController.clear();
        });
      }
    } catch (error) {
      _showMessage(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _toggleMode() {
    setState(() {
      _registerMode = !_registerMode;
      _confirmPasswordController.clear();
      if (_registerMode && _passwordController.text == '123456') _passwordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                elevation: 0,
                color: AppColors.adaptiveSurface(context),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset('assets/images/serviceflow_logo.png', height: 92),
                      const SizedBox(height: 16),
                      Text(
                        _registerMode ? 'Criar conta' : 'ServiceFlow',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.adaptiveText(context),
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _registerMode ? 'Cadastre-se para acessar o sistema' : 'Gestão inteligente de ordens de serviço',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.adaptiveMuted(context)),
                      ),
                      const SizedBox(height: 28),
                      if (_registerMode) ...[
                        CustomTextField(controller: _nameController, label: 'Nome', icon: Icons.person, textInputAction: TextInputAction.next),
                        const SizedBox(height: 16),
                      ],
                      CustomTextField(controller: _emailController, label: 'E-mail', icon: Icons.email, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next),
                      const SizedBox(height: 16),
                      CustomTextField(controller: _passwordController, label: 'Senha', icon: Icons.lock, obscureText: true, textInputAction: _registerMode ? TextInputAction.next : TextInputAction.done),
                      if (_registerMode) ...[
                        const SizedBox(height: 16),
                        CustomTextField(controller: _confirmPasswordController, label: 'Confirmação de senha', icon: Icons.lock_outline, obscureText: true, textInputAction: TextInputAction.done),
                      ],
                      const SizedBox(height: 24),
                      CustomPrimaryButton(
                        text: _loading ? (_registerMode ? 'Cadastrando...' : 'Entrando...') : (_registerMode ? 'Cadastrar' : 'Entrar'),
                        icon: _registerMode ? Icons.person_add : Icons.login,
                        onPressed: _loading ? null : (_registerMode ? _register : _login),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: _loading ? null : _toggleMode,
                        child: Text(_registerMode ? 'Já tenho cadastro' : 'Criar novo usuário'),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _registerMode ? 'Senha mínima: 6 caracteres.' : 'Modo demo: use qualquer e-mail válido e senha com 6+ caracteres.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: isDark ? AppColors.darkMuted : AppColors.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
