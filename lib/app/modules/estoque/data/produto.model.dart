import '../../../core/base/base_model.dart';

class Produto extends BaseModel<Produto> {
  final String nome;
  final String? descricao;
  final int quantidade;
  final int quantidadeMinima;
  final double valorUnitario;
  final int ativo;

  const Produto({super.id, required this.nome, this.descricao, this.quantidade = 0, this.quantidadeMinima = 0, this.valorUnitario = 0, this.ativo = 1, super.isSync, super.createdAt});
  bool get abaixoMinimo => quantidade <= quantidadeMinima;

  factory Produto.fromMap(Map<String, dynamic> map) => Produto(id: map['id'] as int?, nome: map['nome']?.toString() ?? '', descricao: map['descricao']?.toString(), quantidade: map['quantidade'] as int? ?? 0, quantidadeMinima: map['quantidade_minima'] as int? ?? 0, valorUnitario: (map['valor_unitario'] as num?)?.toDouble() ?? 0, ativo: map['ativo'] as int? ?? 1, isSync: map['is_sync'] as int? ?? 0, createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''));

  @override
  Map<String, dynamic> toMap() => {'id': id, 'nome': nome, 'descricao': descricao, 'quantidade': quantidade, 'quantidade_minima': quantidadeMinima, 'valor_unitario': valorUnitario, 'ativo': ativo, 'is_sync': isSync, 'created_at': createdAt?.toIso8601String()};

  @override
  Produto copyWith({int? id, int? isSync, DateTime? createdAt, String? nome, String? descricao, int? quantidade, int? quantidadeMinima, double? valorUnitario, int? ativo}) => Produto(id: id ?? this.id, nome: nome ?? this.nome, descricao: descricao ?? this.descricao, quantidade: quantidade ?? this.quantidade, quantidadeMinima: quantidadeMinima ?? this.quantidadeMinima, valorUnitario: valorUnitario ?? this.valorUnitario, ativo: ativo ?? this.ativo, isSync: isSync ?? this.isSync, createdAt: createdAt ?? this.createdAt);
}
