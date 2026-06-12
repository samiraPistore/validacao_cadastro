class Users {
  final String? id; // Permite receber o id do backend
  final String nome;
  final String email;
  final String senha;

  Users({
    this.id,
    required this.nome,
    required this.email,
    required this.senha,
  });

  // Converte um JSON em um objeto Users a partir dos dados da API
  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      id: json['id'],
      nome: json['nome'],
      email: json['email'],
      senha: json['senha'],
    );
  }

  // Converte um objeto Users para JSON permitindo envio para API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'email': email,
      'senha': senha,
    };
  }
}