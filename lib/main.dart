import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:teste/data/respositories/auth/auth_respository.dart';
import 'package:teste/data/services/auth/auth_service.dart';
import 'package:teste/ui/auth/auth_view.dart';
import 'package:teste/ui/auth/auth_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => AuthViewModel(
        AuthRepository(
          AuthService(),
        ),
      ),
      child: MaterialApp(
        title: 'Flutter Clean Architecture Example',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const AuthView(),
      ),
    );
  }
}
