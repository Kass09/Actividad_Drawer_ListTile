import 'package:flutter/material.dart';

class ContactoScreen extends StatelessWidget {
  const ContactoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ContactoScreen'),),
      body: Center(
        child: Column(
          children: [
            Text('Bienvenidos a nuesta pagina de ContactoScreen')
          ],
        ),
      ),
    );
  }
}