import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dynacontrol_app/models/backup.dart';
import 'package:dynacontrol_app/models/espaco_hd.dart';
import 'package:dynacontrol_app/services/backup_service.dart';

class BackupPage extends StatefulWidget {
  const BackupPage({super.key});

  @override
  State<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends State<BackupPage> {
  List<Backup> backups = [];
  EspacoHd? espacoHd;

  bool carregando = true;
  String mensagem = '';
  String mensagemHd = '';

  @override
  void initState() {
    super.initState();
    buscarBackups();
  }

  // -------------------------------------------------------
  // Buscar backups e espaço atual do HD
  // -------------------------------------------------------
  Future<void> buscarBackups() async {
    setState(() {
      carregando = true;
      mensagem = '';
      mensagemHd = '';
      espacoHd = null;
      backups = [];
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final endpoint = prefs.getString('endpoint');

      if (!mounted) return;

      if (endpoint == null || endpoint.isEmpty) {
        setState(() {
          mensagem = 'Endpoint da empresa não configurado.';
        });
        return;
      }

      // Consultar espaço atual do HD
      try {
        final resultadoHd =
            await BackupService.buscarEspacoHd(endpoint);

        if (!mounted) return;

        setState(() {
          espacoHd = resultadoHd;
        });
      } catch (e) {
        if (!mounted) return;

        setState(() {
          mensagemHd = 'Não foi possível consultar o HD.';
        });
      }

      // Consultar histórico de backups
      try {
        final resultado =
            await BackupService.buscarRelacaoBackup(endpoint);

        resultado.sort((a, b) {
          final dataA = '${a.data} ${a.hora}';
          final dataB = '${b.data} ${b.hora}';

          return dataB.compareTo(dataA);
        });

        if (!mounted) return;

        setState(() {
          backups = resultado
              .where((backup) => backup.encontrado)
              .toList();

          if (backups.isEmpty) {
            mensagem = 'Nenhum backup encontrado.';
          }
        });
      } catch (e) {
        if (!mounted) return;

        setState(() {
          mensagem = 'Erro ao buscar backups: $e';
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        mensagem = 'Erro ao consultar dados: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          carregando = false;
        });
      }
    }
  }

  // -------------------------------------------------------
  // Formatar data
  // -------------------------------------------------------
  String formatarData(String data) {
    final partes = data.split('-');

    if (partes.length != 3) return data;

    return '${partes[2]}/${partes[1]}/${partes[0]}';
  }

  // -------------------------------------------------------
  // Formatar valores em GB
  // -------------------------------------------------------
  String formatarGb(double valor) {
    return '${valor.toStringAsFixed(2).replaceAll('.', ',')} GB';
  }

  String formatarPercentual(double valor) {
    return '${valor.toStringAsFixed(2).replaceAll('.', ',')}%';
  }

  // -------------------------------------------------------
  // Definir cor conforme utilização do HD
  // -------------------------------------------------------
  Color corUtilizacao(double percentual) {
    if (percentual >= 90) {
      return Colors.red;
    }

    if (percentual >= 70) {
      return Colors.orange;
    }

    return Colors.green;
  }

  // -------------------------------------------------------
  // Cartão de armazenamento atual
  // -------------------------------------------------------
  Widget cartaoEspacoHd(EspacoHd hd) {
    final cor = corUtilizacao(hd.percentualUsado);

    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.storage,
              size: 40,
              color: Colors.blue,
            ),

            const SizedBox(height: 10),

            const Text(
              'Armazenamento do servidor - C:',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Espaço livre atual',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 6),

            Text(
              formatarGb(hd.livre),
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: cor,
              ),
            ),

            const SizedBox(height: 20),

            // Barra de utilização do HD
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (hd.percentualUsado / 100)
                    .clamp(0.0, 1.0)
                    .toDouble(),
                minHeight: 14,
                backgroundColor: Colors.green.shade100,
                valueColor: AlwaysStoppedAnimation<Color>(
                  cor,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${formatarPercentual(hd.percentualUsado)} utilizado',
                  style: TextStyle(
                    color: cor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${formatarPercentual(100 - hd.percentualUsado)} livre',
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Divider(),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Text('Capacidade total'),
                Text(
                  formatarGb(hd.total),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Text('Espaço utilizado'),
                Text(
                  formatarGb(hd.usado),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              'Espaço consultado em tempo real',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------
  // Tela principal
  // -------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Monitoramento de Backup'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: carregando ? null : buscarBackups,
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: buscarBackups,
        child: carregando
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : ListView(
                physics:
                    const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [

                  // Espaço atual do HD
                  if (espacoHd != null) ...[
                    cartaoEspacoHd(espacoHd!),
                    const SizedBox(height: 20),
                  ],

                  if (mensagemHd.isNotEmpty) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          mensagemHd,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Espaço registrado no último backup
                  if (backups.isNotEmpty) ...[
                    Card(
                      color: Colors.blue.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.storage,
                              size: 40,
                              color: Colors.blue,
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Espaço livre no HD no último backup',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              backups.first.espacoHd,
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              'Último registro: '
                              '${formatarData(backups.first.data)} '
                              'às ${backups.first.hora}',
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],

                  const Text(
                    'Histórico de backups',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  if (mensagem.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        mensagem,
                        textAlign: TextAlign.center,
                      ),
                    ),

                  ...backups.map((backup) {
                    return Card(
                      margin: const EdgeInsets.only(
                        bottom: 10,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.backup,
                                  color: Colors.blue,
                                  size: 32,
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        formatarData(backup.data),
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),
                                      Text(backup.hora),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ],
                            ),

                            const Divider(),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Tamanho do backup'),
                                Text(
                                  backup.tamanho,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Espaço livre no HD'),
                                Text(
                                  backup.espacoHd,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
      ),
    );
  }
}