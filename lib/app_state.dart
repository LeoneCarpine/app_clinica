import 'package:flutter/material.dart';

/// Usando o ChangeNotifier para avisar as telas sempre que algo mudar.
class AppState extends ChangeNotifier {
  // Variável privada que guarda o e-mail do usuário logado.
  // Começa vazia, indicando que ninguém está logado.
  String _usuarioLogado = '';

  // Uma forma segura das telas lerem quem é o usuário logado.
  String get usuarioLogado => _usuarioLogado;

  /// Função para simular quando o usuário faz o login na nossa tela.
  void fazerLogin(String email) {
    _usuarioLogado = email;
    
    // Avisa o app que os dados mudaram! Atualizando as telas
    notifyListeners(); 
  }

  /// Função para simular a saída (logout) do usuário.
  void fazerLogout() {
    _usuarioLogado = '';
    notifyListeners();
  }
}