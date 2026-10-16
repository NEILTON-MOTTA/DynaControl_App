class Vendavendedores {
  final String nome;
  final double vendas;
  final bool encontrado;

  const Vendavendedores({
    required this.nome,
    required this.vendas,
    required this.encontrado,
  });

  factory Vendavendedores.fromJson(Map<String, dynamic> json) {
    return Vendavendedores(
      nome: json['nome']?.toString() ?? '',
      vendas: (json['vendas'] as num?)?.toDouble() ?? 0,
      encontrado: json['encontrado'] == true,
    );
  }
}