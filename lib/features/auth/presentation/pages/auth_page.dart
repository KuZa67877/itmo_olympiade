import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itmo_app/features/auth/presentation/widgets/auth_text_field.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key, required this.onSuccess});
  final VoidCallback onSuccess;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, next) => next is AuthSuccess,
      listener: (context, state) {
        if (state is AuthSuccess) {
          onSuccess();
        }
      },
      builder: (context, state) {
        final bool loading = state is AuthLoading;
        return Scaffold(
          appBar: AppBar(title: const Text('Авторизация')),
          body: Column(
            children: [
              AuthTextField(obscureText: false),
              AuthTextField(obscureText: true),
              ElevatedButton(
                onPressed: loading ? null : () => context.read<AuthBloc>().add(AuthLoginRequested()),
                child: Text(loading ? 'Входим...' : 'Войти'),
              ),
            ],
          ),
        );
      },
    );
  }
}
