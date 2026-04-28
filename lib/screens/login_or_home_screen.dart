
import 'package:flutter/material.dart';

class LoginOrHomeScreen extends StatelessWidget {
  const LoginOrHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /* body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return HomeScreen();
          } else {
            return LoginOrRegisterScreen();
          }
        },
      ), */
    );
  }
}
