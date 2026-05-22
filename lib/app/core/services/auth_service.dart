import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../modules/usuarios/data/usuario.model.dart';
import '../../modules/usuarios/data/usuario.repository.dart';
import '../helpers/app_config.dart';
import '../logging/log_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final LogService _logger = LogService();

  factory AuthService() => _instance;
  AuthService._internal();

  Future<bool> login(String email, String password) async {
    try {
      final normalizedEmail = _validateEmail(email);
      _validatePassword(password);

      if (AppConfig.hasSupabaseConfig) {
        final response = await Supabase.instance.client.auth.signInWithPassword(email: normalizedEmail, password: password);
        final token = response.session?.accessToken;
        if (token == null) throw Exception('Token não retornado pelo Supabase.');
        await _storage.write(key: 'jwt_token', value: token);
      } else {
        await _storage.write(key: 'jwt_token', value: 'demo-token');
      }

      await _storage.write(key: 'user_email', value: normalizedEmail);
      await _logger.info('AuthService', 'login', 'Login realizado para $normalizedEmail');
      return true;
    } catch (error) {
      await _logger.error('AuthService', 'login', error.toString());
      rethrow;
    }
  }

  Future<bool> register({required String nome, required String email, required String password, required String confirmPassword}) async {
    try {
      final normalizedName = nome.trim();
      final normalizedEmail = _validateEmail(email);
      _validateName(normalizedName);
      _validatePassword(password);
      if (password != confirmPassword) throw Exception('A confirmação de senha não confere.');

      final repository = UsuarioRepository();
      final existingUser = await repository.findByEmail(normalizedEmail);
      if (existingUser != null && !AppConfig.hasSupabaseConfig) {
        throw Exception('Já existe um usuário cadastrado com este e-mail.');
      }

      String? supabaseId;
      String? token;

      if (AppConfig.hasSupabaseConfig) {
        final response = await Supabase.instance.client.auth.signUp(
          email: normalizedEmail,
          password: password,
          data: {'nome_completo': normalizedName},
        );
        supabaseId = response.user?.id;
        token = response.session?.accessToken;
      } else {
        token = 'demo-token';
      }

      final user = Usuario(
        supabaseId: supabaseId,
        email: normalizedEmail,
        nomeCompleto: normalizedName,
        perfil: 'tecnico',
        ultimoLogin: DateTime.now(),
        isSync: AppConfig.hasSupabaseConfig ? 1 : 0,
        createdAt: DateTime.now(),
      );

      if (existingUser == null) {
        await repository.insert(user);
      } else {
        await repository.update(user.copyWith(id: existingUser.id, isSync: 0));
      }

      if (token != null && token.isNotEmpty) {
        await _storage.write(key: 'jwt_token', value: token);
        await _storage.write(key: 'user_email', value: normalizedEmail);
      }

      await _logger.info('AuthService', 'register', 'Cadastro realizado para $normalizedEmail');
      return token != null && token.isNotEmpty;
    } catch (error) {
      await _logger.error('AuthService', 'register', error.toString());
      rethrow;
    }
  }

  Future<void> logout() async {
    if (AppConfig.hasSupabaseConfig) await Supabase.instance.client.auth.signOut();
    await _storage.delete(key: 'jwt_token');
    await _storage.delete(key: 'user_email');
    await _logger.info('AuthService', 'logout', 'Logout realizado.');
  }

  Future<bool> isAuthenticated() async {
    final token = await _storage.read(key: 'jwt_token');
    return token != null && token.isNotEmpty;
  }

  Future<String?> currentEmail() => _storage.read(key: 'user_email');

  String _validateEmail(String email) {
    final normalized = email.trim().toLowerCase();
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (normalized.isEmpty || !regex.hasMatch(normalized)) throw Exception('Informe um e-mail válido.');
    return normalized;
  }

  void _validateName(String name) {
    if (name.trim().length < 3) throw Exception('Informe o nome com pelo menos 3 caracteres.');
  }

  void _validatePassword(String password) {
    if (password.length < 6) throw Exception('A senha deve ter pelo menos 6 caracteres.');
  }
}
