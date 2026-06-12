import 'package:flutter/material.dart';
import 'package:my_form/components/form_cadastro.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              FormCadastro(),
            ],
          ),
        ),
      ),
    );
  }
}