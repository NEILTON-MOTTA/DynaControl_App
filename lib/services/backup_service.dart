import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/backup.dart';
import 'package:dynacontrol_app/models/espaco_hd.dart';
class BackupService {
  static const String apiKey = 'sk_live_dc_9f4a7c2e1b8d6f3a5c2e7d9b4f1a8c6';

  static Future<List<Backup>> buscarRelacaoBackup(
      String endpoint) async {
    final url = Uri.parse('$endpoint/relacao_backup');

    try {
      final resposta = await http.get(
        url,
        headers: {
          'X-API-Key': apiKey,
          'Content-Type': 'application/json',
        },
      );

      if (resposta.statusCode == 200) {
        final dados = jsonDecode(resposta.body);

        final List<dynamic> items = dados['items'] ?? [];

        return items
            .map(
              (item) => Backup.fromJson(
                item as Map<String, dynamic>,
              ),
            )
            .toList();
      }

      throw Exception(
        'Erro ${resposta.statusCode}: ${resposta.body}',
      );
    } catch (e) {
      throw Exception('Erro ao buscar relação de backup: $e');
    }
  }

static Future<EspacoHd> buscarEspacoHd(String endpoint) async {
  final url = Uri.parse('$endpoint/espaco_hd');

  try {
    final resposta = await http.get(
      url,
      headers: {
        'X-API-Key': apiKey,
        'Content-Type': 'application/json',
      },
    );

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      return EspacoHd.fromJson(dados);
    }

    throw Exception(
      'Erro ${resposta.statusCode}: ${resposta.body}',
    );
  } catch (e) {
    throw Exception('Erro ao consultar espaço no HD: $e');
  }
}

}

