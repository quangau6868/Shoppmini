import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopmini/features/auth/bloc/auth_bloc.dart';
import 'package:shopmini/features/auth/bloc/auth_event.dart';
import 'package:shopmini/features/auth/bloc/auth_state.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          /// LOGIN SUCCESS → HOME
          if (state is AuthSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );

            Navigator.pushReplacementNamed(context, '/home');
          }

          /// LOGIN ERROR
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: usernameCtrl,
                  decoration:
                  const InputDecoration(labelText: 'Username'),
                ),
                TextField(
                  controller: passwordCtrl,
                  decoration:
                  const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                ),
                const SizedBox(height: 20),

                /// LOGIN BUTTON
                state is AuthLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(
                      LoginEvent(
                        usernameCtrl.text,
                        passwordCtrl.text,
                      ),
                    );
                  },
                  child: const Text('Login'),
                ),

                const SizedBox(height: 12),

                /// REGISTER BUTTON
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/register');
                  },
                  child: const Text('Create new account'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
