import 'package:flutter/material.dart';
import 'package:my_form/components/text_input.dart';
import 'package:my_form/model/user_model.dart';
import 'package:my_form/providers/user_provider.dart';
import 'package:my_form/routes/app_routes.dart';
import 'package:provider/provider.dart';

class FormCadastro extends StatefulWidget {
  const FormCadastro({super.key});

  @override
  State<FormCadastro> createState() => _FormCadastroState();
}

class _FormCadastroState extends State<FormCadastro> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();
  final _cursoController = TextEditingController();
  final _cidadeController = TextEditingController();
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  // 1. APAGADO: A linha "bool _isLoading = false;" foi removida daqui!

  @override
  void dispose() {
    _nomeController.dispose();
    _cursoController.dispose();
    _cidadeController.dispose();
    _emailController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final novoUsuario = Users(
      nome: _nomeController.text,
      email: _emailController.text,
      senha: _senhaController.text,
    );

    try {
      await context.read<UserProvider>().cadastrarEAutenticar(novoUsuario);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Conta criada com sucesso!'),
          backgroundColor: Color.fromARGB(255, 77, 89, 122),
        ),
      );

      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.perfil,
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      
      String mensagemErro = e.toString().replaceAll('Exception: ', '');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensagemErro.isNotEmpty ? mensagemErro : 'Falha ao realizar cadastro ou login.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // 2. ADICIONADO: Escuta o estado do loading direto do seu UserProvider em tempo real
    final isLoadingProvider = context.watch<UserProvider>().isLoading;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextFormField(
            controller: _nomeController,
            label: 'Nome completo',
            validator: (value) =>
                value == null || value.trim().isEmpty ? 'Insira seu nome' : null,
          ),
          const SizedBox(height: 16),
          
          CustomTextFormField(
            controller: _emailController,
            label: 'E-mail',
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.trim().isEmpty) return 'Insira seu e-mail';
              if (!value.contains('@')) return 'E-mail inválido';
              return null;
            },
          ),
          const SizedBox(height: 16),
          
          CustomTextFormField(
            controller: _senhaController,
            label: 'Senha',
            obscureText: true,
            textInputAction: TextInputAction.done,
            validator: (value) {
              if (value == null || value.isEmpty) return 'Insira uma senha';
              if (value.length < 6) return 'A senha deve ter no mínimo 6 caracteres';
              return null;
            },
          ),
          const SizedBox(height: 32),
          
          // 3. ATUALIZADO: Agora usamos a variável do Provider para decidir o que renderizar
          isLoadingProvider
              ? const CircularProgressIndicator()
              : SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 37, 61, 80),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: _submitForm,
                    child: const Text('Cadastrar-se', style: TextStyle(fontSize: 16)),
                  ),
                ),
        ],
      ),
    );
  }
}