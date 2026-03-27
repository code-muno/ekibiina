import 'package:flutter/material.dart';
import '../models/app_settings.dart';
import '../services/database_service.dart';
import 'create_password_screen.dart';
import 'login_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _loading = true;
  bool _hasPassword = false;

  @override
  void initState() {
    super.initState();
    _checkPassword();
  }

  Future<void> _checkPassword() async {
    final settings = DatabaseService().getSettings();
    setState(() {
      _hasPassword = settings != null;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_hasPassword) {
      return const LoginScreen();
    }

    return const CreatePasswordScreen();
  }
}
