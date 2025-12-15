import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/data/repositories/auth_repository.dart';
import 'features/auth/data/services/auth_api_service.dart';

// AUTH
import 'features/auth/page/login_page.dart';
import 'features/auth/page/register_page.dart';

// PRODUCT / APP
import 'package:shopmini/features/product/page/home_page.dart';
import 'package:shopmini/features/product/page/product_page.dart';
import 'package:shopmini/features/product/page/profile_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc(
            AuthRepository(AuthApiService()),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        /// entry point
        initialRoute: '/login',

        routes: {
          '/login': (_) =>  LoginPage(),
          '/register': (_) => const RegisterPage(),
          '/home': (_) => HomePage(),
          '/product': (_) => const ProductPage(),
          '/profile': (_) => const ProfilePage(),
        },
      ),
    );
  }
}
