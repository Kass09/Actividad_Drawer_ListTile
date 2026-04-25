import 'package:flutter/material.dart';

class VisionScreen extends StatelessWidget {
  const VisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Vision corporativa'),),
      body: Center(
        child: Column(
          children: [
            Text('Bienvenidos a nuesta pagina de Vision')
          ],
        ),
      ),
    );
  }
}