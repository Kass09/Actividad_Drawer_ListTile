import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/app_menu.dart';
import 'package:flutter_application_1/presentation/screens/mision_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int contador = 0;
  String msg = 'Clicks';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CounterApp'),
        actions: [
          IconButton(
            onPressed: () => {exit(0)},
            icon: Icon(Icons.logout_rounded),
          ),
        ],
        //leading: Icon(Icons.menu_book_rounded),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Text('Menu')),
            ListTile(
              title: Text('Home'),
              subtitle: Text('Mi primera aplicacion'),
              leading: CircleAvatar(child: Icon(Icons.home)),
              onTap: () => {},
            ),
            ListTile(
              title: Text('Mision'),
              subtitle: Text('Mi primera aplicacion'),
              leading: CircleAvatar(child: Icon(Icons.military_tech_sharp)),
              onTap: () => {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MisionScreen()),
                ),
              },
            ),
            ...AppMenu().obtenerMenu(context)
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              msg,
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => {
              setState(() {
                contador = 0;
                msg = resolverclicks(contador);
              }),
            },
            child: Icon(Icons.refresh_rounded),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              setState(() {
                contador++;
                msg = resolverclicks(contador);
              });
            },
            child: Icon(Icons.plus_one_rounded),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              setState(() {
                contador = contador <= 0 ? 0 : contador - 1;
                msg = resolverclicks(contador);
              });
            },
            child: Icon(Icons.exposure_minus_1_rounded),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  
String resolverclicks(int contador) {
  return contador == 0 || contador != 1 ? 'Clicks' : 'Click';
}
}
