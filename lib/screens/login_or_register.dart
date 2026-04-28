import 'package:afrood/screens/login_screen.dart';
import 'package:afrood/screens/register_screen.dart';
import 'package:flutter/material.dart';

class LoginOrRegisterScreen extends StatefulWidget {
  const LoginOrRegisterScreen({super.key});

  @override
  State<LoginOrRegisterScreen> createState() => _LoginOrRegister();
}

class _LoginOrRegister extends State<LoginOrRegisterScreen> {
  bool showLoginScreen = true;
  void toggleScreens() {
    setState(() {
      showLoginScreen = !showLoginScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginScreen) {
      return LoginScreen(
        onPressed: toggleScreens,
      );
    } else {
      return RegisterScreen(
        onPressed: toggleScreens,
      );
    }
  }
}
