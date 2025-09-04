import 'package:app_controle_caixa/movimentacao.dart';
import 'package:flutter/material.dart';

class CaixaHomePage extends StatefulWidget {
  const CaixaHomePage({super.key});

  @override
  State<CaixaHomePage> createState() => _CaixaHomePageState();
}

class _CaixaHomePageState extends State<CaixaHomePage> {
  final List<Movimentacao> _movimentacoes = [];

  double get saldo {
    double total = 0;
    for (var m in _movimentacoes) {
      total += m.entrada ? m.valor : -m.valor;
    }
    return total;
  }

  void _adicionarMovimentacao() {
    final descricaoController = TextEditingController();
    final valorController = TextEditingController();
    bool entrada = true;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Nova Movimentação "),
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
                      setState(() {
                        _movimentacoes.add(
                          Movimentacao(
                            descricao: descricao,
                            valor: valor,
                            entrada: entrada,
                            data: DateTime.now(),
                          ),
                        );
                      });
                      Navigator.pop(context);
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
            child: ListView.builder(
              itemCount: _movimentacoes.length,
              itemBuilder: (context, index) {
                final m = _movimentacoes[index];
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
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarMovimentacao,
        child: const Icon(Icons.add),
      ),
    );
  }
}
