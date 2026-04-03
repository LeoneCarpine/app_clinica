import 'package:flutter/material.dart';

void main() {
  // runApp diz ao Flutter qual é o "widget" (componente) raiz do app.
  runApp(const AppClinica());
}

// StatelessWidget significa que este componente não muda sua estrutura visual sozinho.
class AppClinica extends StatelessWidget {
  const AppClinica({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp é a base que fornece recursos de design e navegação.
    return MaterialApp(
      title: 'App Clínica',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Por enquanto, colocamos uma tela simples com um texto no centro.
      // Mais à frente, vamos trocar isso pelo nosso sistema de navegação (rotas).
      home: const Scaffold(
        body: Center(
          child: Text('A base do nosso app está pronta!'),
        ),
      ),
    );
  }
}