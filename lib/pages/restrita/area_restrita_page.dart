import 'package:flutter/material.dart';
import 'package:dynacontrol_app/pages/produtos/menu_produtos_page.dart';
import 'package:dynacontrol_app/pages/adm/adm.dart';
import 'package:dynacontrol_app/pages/adm/cmv_page.dart';
import 'package:dynacontrol_app/pages/adm/cmv_fornecedor_page.dart';
import 'package:dynacontrol_app/pages/adm/fluxo_caixa_entradas_page.dart';
import 'package:dynacontrol_app/pages/adm/fluxo_caixa_saidas_page.dart';
import 'package:dynacontrol_app/pages/adm/contas_pagar_page.dart';
import 'package:dynacontrol_app/pages/adm/vendas_vendedores.dart';
import 'package:dynacontrol_app/pages/backup/backup_page.dart';

class AreaRestritaPage extends StatelessWidget {
  const AreaRestritaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Área Restrita'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Inventário de produtos
          Card(
            child: ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text('Inventário de produtos'),
              subtitle: const Text('Ajustar quantidade de produtos'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MenuprodutosPage(
                      modoInventario: true,
                    ),
                  ),
                );
              },
            ),
          ),

          // Faturamento
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Faturamento'),
              subtitle: const Text('Relatório diário de vendas'),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdmPage(),
                  ),
                );
              },
            ),
          ),

          // Comparativo CMV X Compras
          Card(
            child: ListTile(
              leading: const Icon(Icons.analytics),
              title: const Text('Comparativo CMV X Compras'),
              subtitle: const Text(
                'Comparativo entre custo do produto vendido e compras',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CmvPage(),
                  ),
                );
              },
            ),
          ),

          // CMV x Pagamento Fornecedor
          Card(
            child: ListTile(
              leading: const Icon(Icons.account_balance_wallet),
              title: const Text('CMV x Pagamento Fornecedor'),
              subtitle: const Text(
                'Comparativo entre CMV e pagamentos a fornecedores',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CmvFornecedorPage(),
                  ),
                );
              },
            ),
          ),

          // Fluxo de Caixa - Entradas
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Fluxo de Caixa - (Entradas)'),
              subtitle: const Text('Resumo de recebimentos'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FluxoCaixaEntradasPage(),
                  ),
                );
              },
            ),
          ),

          // Fluxo de Caixa - Saídas
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Fluxo de Caixa - (saidas)'),
              subtitle: const Text('lista de saidas do caixa'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FluxoCaixaSaidasPage(),
                  ),
                );
              },
            ),
          ),

          // Contas a Pagar
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Contas a Pagar'),
              subtitle: const Text(
                'Boletos a pagar na data de hoje',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContasPagarPage(),
                  ),
                );
              },
            ),
          ),

          // Desempenho dos vendedores
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Desempenho dos vendedores'),
              subtitle: const Text(
                'Desempenho dos vendedores do dia',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VendasVendedores(),
                  ),
                );
              },
            ),
          ),

          // Monitoramento de Backup
          Card(
            child: ListTile(
              leading: const Icon(Icons.backup),
              title: const Text('Monitoramento de Backup'),
              subtitle: const Text(
                'Histórico de backups e espaço disponível no HD',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BackupPage(),
                  ),
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}