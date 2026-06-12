import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_form/model/user_model.dart';

class UserService {
  static const String baseUrl = 'http://10.196.200.12:3040';

  static Future<Users> addUser(Users user) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Erro ao cadastrar');
    } 

    return Users.fromJson(jsonDecode(response.body));
  }

  static Future<Users> updateUser(Users user) async {
    // 1. Usamos user.id (ou o nome do campo de ID do seu modelo)
    final response = await http.put(
      Uri.parse('$baseUrl/users/${user.id}'), 
      headers: {'Content-Type': 'application/json'},
      // 2. Removemos as chaves extras {} de dentro do jsonEncode
      body: jsonEncode(user.toJson()), 
    );

    if (response.statusCode == 200) {
      return Users.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao atualizar perfil');
    }
  }

  static Future<String> login(String email, String senha) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      // Enviamos apenas o email e a senha que o backend espera
      body: jsonEncode({
        'email': email,
        'senha': senha,
      }),
    );

    if (response.statusCode == 200) {
      // Se deu certo, decodificamos a resposta
      final Map<String, dynamic> data = jsonDecode(response.body);
      // Retornamos o token que veio do backend
      return data['token'];
    } else {
      // Se o backend der erro (ex: 400), pegamos a mensagem de erro ou usamos uma padrão
      throw Exception('E-mail ou senha inválidos');
    }
  }
}
