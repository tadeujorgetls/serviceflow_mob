import '../../../core/base/base_model.dart';

class Cliente extends BaseModel<Cliente> {
  final String nome;
  final String email;
  final String telefone;
  final String? documento;
  final String? endereco;
  final String? cidade;
  final String? estado;
  final String? cep;
  final int ativo;

  const Cliente({super.id, required this.nome, required this.email, required this.telefone, this.documento, this.endereco, this.cidade, this.estado, this.cep, this.ativo = 1, super.isSync, super.createdAt});

  factory Cliente.fromMap(Map<String, dynamic> map) => Cliente(
        id: map['id'] as int?,
        nome: map['nome']?.toString() ?? '',
        email: map['email']?.toString() ?? '',
        telefone: map['telefone']?.toString() ?? '',
        documento: map['documento']?.toString(),
        endereco: map['endereco']?.toString(),
        cidade: map['cidade']?.toString(),
        estado: map['estado']?.toString(),
        cep: map['cep']?.toString(),
        ativo: map['ativo'] as int? ?? 1,
        isSync: map['is_sync'] as int? ?? 0,
        createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''),
      );

  @override
  Map<String, dynamic> toMap() => {'id': id, 'nome': nome, 'email': email, 'telefone': telefone, 'documento': documento, 'endereco': endereco, 'cidade': cidade, 'estado': estado, 'cep': cep, 'ativo': ativo, 'is_sync': isSync, 'created_at': createdAt?.toIso8601String()};

  @override
  Cliente copyWith({int? id, int? isSync, DateTime? createdAt, String? nome, String? email, String? telefone, String? documento, String? endereco, String? cidade, String? estado, String? cep, int? ativo}) => Cliente(id: id ?? this.id, nome: nome ?? this.nome, email: email ?? this.email, telefone: telefone ?? this.telefone, documento: documento ?? this.documento, endereco: endereco ?? this.endereco, cidade: cidade ?? this.cidade, estado: estado ?? this.estado, cep: cep ?? this.cep, ativo: ativo ?? this.ativo, isSync: isSync ?? this.isSync, createdAt: createdAt ?? this.createdAt);
}
