import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login corporativa'),),
      body: Center(
        child: Column(
          children: [
            Text('Bienvenidos a nuesta pagina de Login')
          ],
        ),
      ),
    );
  }
}