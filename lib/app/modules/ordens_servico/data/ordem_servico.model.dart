import '../../../core/base/base_model.dart';

class OrdemServico extends BaseModel<OrdemServico> {
  final int clienteId;
  final int tecnicoId;
  final String? observacao;
  final String? pecasAplicadas;
  final double valorPecas;
  final String? fotoAntes;
  final String? fotoDepois;
  final String? assinatura;
  final int ativo;

  const OrdemServico({super.id, required this.clienteId, required this.tecnicoId, this.observacao, this.pecasAplicadas, this.valorPecas = 0, this.fotoAntes, this.fotoDepois, this.assinatura, this.ativo = 1, super.isSync, super.createdAt});

  factory OrdemServico.fromMap(Map<String, dynamic> map) => OrdemServico(id: map['id'] as int?, clienteId: map['cliente_id'] as int? ?? 0, tecnicoId: map['tecnico_id'] as int? ?? 0, observacao: map['observacao']?.toString(), pecasAplicadas: map['pecas_aplicadas']?.toString(), valorPecas: (map['valor_pecas'] as num?)?.toDouble() ?? 0, fotoAntes: map['foto_antes']?.toString(), fotoDepois: map['foto_depois']?.toString(), assinatura: map['assinatura']?.toString(), ativo: map['ativo'] as int? ?? 1, isSync: map['is_sync'] as int? ?? 0, createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''));

  @override
  Map<String, dynamic> toMap() => {'id': id, 'cliente_id': clienteId, 'tecnico_id': tecnicoId, 'observacao': observacao, 'pecas_aplicadas': pecasAplicadas, 'valor_pecas': valorPecas, 'foto_antes': fotoAntes, 'foto_depois': fotoDepois, 'assinatura': assinatura, 'ativo': ativo, 'is_sync': isSync, 'created_at': createdAt?.toIso8601String()};

  @override
  OrdemServico copyWith({int? id, int? isSync, DateTime? createdAt, int? clienteId, int? tecnicoId, String? observacao, String? pecasAplicadas, double? valorPecas, String? fotoAntes, String? fotoDepois, String? assinatura, int? ativo}) => OrdemServico(id: id ?? this.id, clienteId: clienteId ?? this.clienteId, tecnicoId: tecnicoId ?? this.tecnicoId, observacao: observacao ?? this.observacao, pecasAplicadas: pecasAplicadas ?? this.pecasAplicadas, valorPecas: valorPecas ?? this.valorPecas, fotoAntes: fotoAntes ?? this.fotoAntes, fotoDepois: fotoDepois ?? this.fotoDepois, assinatura: assinatura ?? this.assinatura, ativo: ativo ?? this.ativo, isSync: isSync ?? this.isSync, createdAt: createdAt ?? this.createdAt);
}
