import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screens/contacto_screen.dart';
import 'package:flutter_application_1/presentation/screens/login_screen.dart';
import 'package:flutter_application_1/presentation/screens/vision_screen.dart';

class AppMenu {
  AppMenu();

  List<Widget> obtenerMenu(BuildContext context) {
    return _menuCustom
        .map(
          (menu) => ListTile(
            title: Text(menu.titulo),
            subtitle: Text(menu.subTitulo),
            leading: CircleAvatar(child: Icon(menu.icono)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => menu.screen),
              );
            },
          ),
        )
        .toList();
  }
}

const List<MenuCustom> _menuCustom = [
  MenuCustom(
    titulo: 'LOGIN',
    subTitulo: 'Inicia sesión para continuar',
    icono: Icons.lock_open_rounded,
    screen: LoginScreen(),
  ),
  MenuCustom(
    titulo: 'CONTACTO',
    subTitulo: 'Estamos para ayudarte',
    icono: Icons.email_outlined,
    screen: ContactoScreen(),
  ),
  MenuCustom(
    titulo: 'VISION',
    subTitulo: 'Hacia dónde nos dirigimos',
    icono: Icons.lightbulb_outline,
    screen: VisionScreen(),
  ),
];

class MenuCustom {
  final String titulo;
  final String subTitulo;
  final IconData icono;
  final Widget screen;

  const MenuCustom({
    required this.titulo,
    required this.subTitulo,
    required this.icono,
    required this.screen,
  });
}
