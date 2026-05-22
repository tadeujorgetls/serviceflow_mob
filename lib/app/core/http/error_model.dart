class ErrorModel {
  final int codeErro;
  final String titulo;
  final String mensagem;

  const ErrorModel({required this.codeErro, required this.titulo, required this.mensagem});

  factory ErrorModel.fromJson(Map<String, dynamic> json) => ErrorModel(
        codeErro: json['codeErro'] is int ? json['codeErro'] as int : 0,
        titulo: json['titulo']?.toString() ?? 'Erro',
        mensagem: json['mensagem']?.toString() ?? 'Erro inesperado.',
      );

  Map<String, dynamic> toJson() => {'codeErro': codeErro, 'titulo': titulo, 'mensagem': mensagem};
}
