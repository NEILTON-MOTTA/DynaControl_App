class EspacoHd {
  final double total;
  final double usado;
  final double livre;
  final double percentualUsado;

  EspacoHd({
    required this.total,
    required this.usado,
    required this.livre,
    required this.percentualUsado,
  });

  factory EspacoHd.fromJson(Map<String, dynamic> json) {
    return EspacoHd(
      total: (json['total'] as num).toDouble(),
      usado: (json['usado'] as num).toDouble(),
      livre: (json['livre'] as num).toDouble(),
      percentualUsado:
          (json['percentual_usado'] as num).toDouble(),
    );
  }
}