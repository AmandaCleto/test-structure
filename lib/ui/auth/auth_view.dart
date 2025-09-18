// lib/modules/auth/views/auth_view.dart

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'package:provider/provider.dart';
import 'package:teste/ui/auth/auth_view_model.dart';
import 'package:teste/ui/login/login_view.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  late ReactionDisposer _navigationDisposer;
  late ReactionDisposer _errorDisposer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final store = context.read<AuthViewModel>();

    // Reação para navegar para a próxima tela.
    _navigationDisposer = reaction(
      (_) => store.navigateToLoginWithEmail,
      (email) {
        if (email != null) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => LoginView(email: email)),
          );
        }
      },
    );

    // Reação para mostrar o modal de erro genérico.
    _errorDisposer = reaction(
      (_) => store.genericError,
      (error) {
        if (error != null) _showErrorModal(error);
      },
    );
  }

  @override
  void dispose() {
    _navigationDisposer();
    _errorDisposer();
    super.dispose();
  }

  void _showErrorModal(String message) {
    if (!mounted) return;
    final store = context.read<AuthViewModel>();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Erro'),
        content: Text(message),
        actions: [
          TextButton(
              onPressed: Navigator.of(context).pop, child: const Text('OK'))
        ],
      ),
    ).then((_) => store.clearGenericError());
  }

  @override
  Widget build(BuildContext context) {
    final store = context.read<AuthViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Verificar E-mail')),
      body: Observer(
        builder: (_) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: store.emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    errorText: store.emailError,
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: store.isLoading ? null : store.checkEmail,
                  child: store.isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Avançar'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
