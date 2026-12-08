class Backup {
  final String data;
  final String hora;
  final String tamanho;
  final String espacoHd;
  final bool encontrado;

  Backup({
    required this.data,
    required this.hora,
    required this.tamanho,
    required this.espacoHd,
    required this.encontrado,
  });

  factory Backup.fromJson(Map<String, dynamic> json) {
    return Backup(
      data: json['Data'] ?? '',
      hora: json['Hora'] ?? '',
      tamanho: json['Tamanho'] ?? '',
      espacoHd: json['Espaco HD'] ?? '',
      encontrado: json['encontrado'] ?? false,
    );
  }
}