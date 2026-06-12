import 'package:flutter/material.dart';
import 'package:my_form/routes/app_routes.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(70),
          child: Column(
            children: [
              Text('Olá, usuário'),
              ElevatedButton(
            onPressed: () {
              // 1. Chama o método de logout do Provider
              context.read<UserProvider>().logout();
          
              // 2. Manda o usuário de volta para a HomePage (Cadastro) 
              // limpando o histórico de telas para ele não conseguir voltar com o botão "voltar" do celular
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.cadastro, // Ou a rota da sua HomePage de cadastro
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Sair da Conta'),
          )
            ],
          ),
        ),
      ),
    );
  }
}