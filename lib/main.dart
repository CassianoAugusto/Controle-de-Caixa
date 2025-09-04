import 'package:app_controle_caixa/caixa_home_page.dart';
import 'package:flutter/material.dart';

void main() {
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
