import 'package:app_controle_caixa/movimentacao.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CaixaHomePage extends StatefulWidget {
  const CaixaHomePage({super.key});

  @override
  State<CaixaHomePage> createState() => _CaixaHomePageState();
}

class _CaixaHomePageState extends State<CaixaHomePage> {
  late Box<Movimentacao> box;

  @override
  void initState() {
    super.initState();
    box = Hive.box<Movimentacao>('movimentacoes');
  }

  double get saldo {
    double total = 0;
    for (var m in box.values) {
      total += m.entrada ? m.valor : -m.valor;
    }
    return total;
  }

  void _adicionarMovimentacao() {
    showDialog(
      context: context,
      builder: (context) {
        final descricaoController = TextEditingController();
        final valorController = TextEditingController();
        bool entrada = true;

        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Nova Movimentação"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: descricaoController,
                    decoration: const InputDecoration(labelText: "Descrição"),
                  ),
                  TextField(
                    controller: valorController,
                    decoration: const InputDecoration(labelText: "Valor"),
                    keyboardType: TextInputType.number,
                  ),
                  Row(
                    children: [
                      const Text("Saída"),
                      Switch(
                        value: entrada,
                        onChanged: (v) {
                          setStateDialog(() {
                            entrada = v;
                          });
                        },
                      ),
                      const Text("Entrada"),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    final descricao = descricaoController.text;
                    final valor = double.tryParse(valorController.text) ?? 0;
                    if (descricao.isNotEmpty && valor > 0) {
                      final nova = Movimentacao(
                        descricao: descricao,
                        valor: valor,
                        entrada: entrada,
                        data: DateTime.now(),
                      );
                      box.add(nova);
                      Navigator.pop(context);
                      setState(() {});
                    }
                  },
                  child: const Text("Salvar"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Controle de Caixa")),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                "Saldo: R\$ ${saldo.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: box.listenable(),
              builder: (context, Box<Movimentacao> box, _) {
                final movs = box.values.toList();
                return ListView.builder(
                  itemCount: movs.length,
                  itemBuilder: (context, index) {
                    final m = movs[index];
                    return ListTile(
                      leading: Icon(
                        m.entrada ? Icons.arrow_upward : Icons.arrow_downward,
                        color: m.entrada ? Colors.green : Colors.red,
                      ),
                      title: Text(m.descricao),
                      subtitle: Text(
                        "${m.data.day}/${m.data.month}/${m.data.year}",
                      ),
                      trailing: Text(
                        "R\$ ${m.valor.toStringAsFixed(2)}",
                        style: TextStyle(
                          color: m.entrada ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      persistentFooterButtons: [
        Center(
          child: IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: "Limpar tudo",
            onPressed: () async {
              bool confirm = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Confirmar"),
                  content: const Text(
                    "Deseja realmente apagar todas as movimentações?",
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancelar"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Sim"),
                    ),
                  ],
                ),
              );
              if (confirm) {
                await box.clear();
                setState(() {});
              }
            },
          ),
        ),
      ],
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarMovimentacao,
        child: const Icon(Icons.add),
      ),
    );
  }
}
