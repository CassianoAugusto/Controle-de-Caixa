import 'package:app_controle_caixa/caixa_home_page.dart';
import 'package:app_controle_caixa/movimentacao.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(MovimentacaoAdapter());
  await Hive.openBox<Movimentacao>('movimentacoes');
  runApp(const CaixaApp());
}

class CaixaApp extends StatelessWidget {
  const CaixaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Controle de Caixa',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CaixaHomePage(),
    );
  }
}
