import '../../../core/base/base_model.dart';

class Usuario extends BaseModel<Usuario> {
  final String? supabaseId;
  final String email;
  final String nomeCompleto;
  final String grupoId;
  final String perfil;
  final DateTime? ultimoLogin;
  final String? avatarLocalPath;
  final String? configuracoes;
  final int ativo;

  const Usuario({super.id, this.supabaseId, required this.email, required this.nomeCompleto, this.grupoId = 'demo', this.perfil = 'tecnico', this.ultimoLogin, this.avatarLocalPath, this.configuracoes, this.ativo = 1, super.isSync, super.createdAt});

  factory Usuario.fromMap(Map<String, dynamic> map) => Usuario(id: map['id'] as int?, supabaseId: map['supabase_id']?.toString(), email: map['email']?.toString() ?? '', nomeCompleto: map['nome_completo']?.toString() ?? '', grupoId: map['grupo_id']?.toString() ?? 'demo', perfil: map['perfil']?.toString() ?? 'tecnico', ultimoLogin: DateTime.tryParse(map['ultimo_login']?.toString() ?? ''), avatarLocalPath: map['avatar_local_path']?.toString(), configuracoes: map['configuracoes']?.toString(), ativo: map['ativo'] as int? ?? 1, isSync: map['is_sync'] as int? ?? 0, createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''));

  @override
  Map<String, dynamic> toMap() => {'id': id, 'supabase_id': supabaseId, 'email': email, 'nome_completo': nomeCompleto, 'grupo_id': grupoId, 'perfil': perfil, 'ultimo_login': ultimoLogin?.toIso8601String(), 'avatar_local_path': avatarLocalPath, 'configuracoes': configuracoes, 'ativo': ativo, 'is_sync': isSync, 'created_at': createdAt?.toIso8601String()};

  @override
  Usuario copyWith({int? id, int? isSync, DateTime? createdAt, String? supabaseId, String? email, String? nomeCompleto, String? grupoId, String? perfil, DateTime? ultimoLogin, String? avatarLocalPath, String? configuracoes, int? ativo}) => Usuario(id: id ?? this.id, supabaseId: supabaseId ?? this.supabaseId, email: email ?? this.email, nomeCompleto: nomeCompleto ?? this.nomeCompleto, grupoId: grupoId ?? this.grupoId, perfil: perfil ?? this.perfil, ultimoLogin: ultimoLogin ?? this.ultimoLogin, avatarLocalPath: avatarLocalPath ?? this.avatarLocalPath, configuracoes: configuracoes ?? this.configuracoes, ativo: ativo ?? this.ativo, isSync: isSync ?? this.isSync, createdAt: createdAt ?? this.createdAt);
}
