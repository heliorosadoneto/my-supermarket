import 'package:app_supermercado/core/widgets/app_button.dart';
import 'package:app_supermercado/core/widgets/app_text_field.dart';
import 'package:app_supermercado/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:app_supermercado/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LoginView();
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrar')),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            context.go('/checkout');
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                const AppTextField(
                  label: 'E-mail',
                  hint: 'seu@email.com',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                const AppTextField(
                  label: 'Senha',
                  hint: '••••••••',
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                AppButton(
                  label: 'Entrar com Google',
                  loading: state is AuthLoading,
                  onPressed: () => context.read<AuthCubit>().loginWithGoogle(),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => context.push('/auth/register'),
                  child: const Text('Cadastrar com Google'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
