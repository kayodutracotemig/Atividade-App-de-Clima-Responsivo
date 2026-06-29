// lib/main.dart

// main.dart é o PONTO DE ENTRADA de todo app Flutter.
// O Dart começa a executar sempre pela função main().
// runApp() recebe o widget raiz e renderiza toda a árvore de widgets.

import 'package:flutter/material.dart';
import 'pages/tela_clima.dart';

void main() {
  // runApp: inicializa o Flutter e coloca o ClimaAgoraApp como raiz da árvore
  runApp(const ClimaAgoraApp());
}

// StatelessWidget: um widget que não precisa guardar estado interno.
// Tudo que ele precisa já está definido no código ou vem de fora.
class ClimaAgoraApp extends StatelessWidget {
  const ClimaAgoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp: configura o tema global, rotas e outros comportamentos do app
    return MaterialApp(
      title: 'Clima Agora',
      debugShowCheckedModeBanner: false, // Remove o banner "DEBUG" no canto
      theme: ThemeData(
        // useMaterial3: ativa a versão mais moderna do Material Design
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0), // Cor base do tema (azul)
        ),
        // fontFamily: define a fonte padrão do app inteiro
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF0F4F8),
      ),
      // home: qual tela aparece quando o app abre
      home: const Scaffold(
        body: TelaClima(),
      ),
    );
  }
}