import 'package:flutter/material.dart';
import 'package:my_form/model/user_model.dart';
import 'package:my_form/services/user_service.dart';

class UserProvider with ChangeNotifier {
  final List<Users> _users = [];
  List<Users> get user => _users;

  // 1. Mudamos para receber alterações de estado de carregamento
  bool _isLoading = false;
  bool get isLoading => _isLoading; // Nome corrigido (sem o 'n' extra)

  String? _token; 
  String? get token => _token;

  Future<void> addUser(Users user) async {
    try {
      final novoUsuario = await UserService.addUser(user);
      _users.add(novoUsuario);
      notifyListeners();
    } catch (e) {
      print('Erro: $e');
      rethrow;
    }
  }

  Future<void> loginComCredenciais(String email, String senha) async {
    try {
      String tokenGerado = await UserService.login(email, senha);
      _token = tokenGerado;
      notifyListeners();
    } catch (e) {
      print('Erro no loginComCredenciais: $e');
      rethrow;
    }
  }

  // 2. NOVO MÉTODO: Centraliza o fluxo de carregar, cadastrar e logar de uma vez só
  Future<void> cadastrarEAutenticar(Users novoUsuario) async {
    try {
      _isLoading = true;
      notifyListeners(); // Ativa a bolinha de loading na interface

      // Passo A: Cadastra no Backend (Node.js)
      final usuarioCadastrado = await UserService.addUser(novoUsuario);
      _users.add(usuarioCadastrado);

      // Passo B: Faz o login imediato usando o e-mail e senha em texto limpo
      String tokenGerado = await UserService.login(novoUsuario.email, novoUsuario.senha);
      _token = tokenGerado;

    } catch (e) {
      print('Erro no fluxo integrado do Provider: $e');
      rethrow; // Repassa o erro para que a UI saiba que falhou e mostre o SnackBar
    } finally {
      _isLoading = false;
      notifyListeners(); // Desativa o loading na interface, dando certo ou errado
    }
  }

  void logout() {
    _token = null;     
    _users.clear();    
    notifyListeners(); 
  }
}