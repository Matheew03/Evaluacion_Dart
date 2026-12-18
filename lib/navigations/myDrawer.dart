import 'package:flutter/material.dart';
 
class MyDrawer extends StatelessWidget {
  final String rutaActual;
 
  const MyDrawer({super.key, required this.rutaActual});
 
  void irARuta(BuildContext context, String ruta) {
    Navigator.pop(context); // Cierra el Drawer
    if (rutaActual != ruta) {
      Navigator.pushReplacementNamed(context, ruta);
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/usuario.png'),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text('Mathew Castro'),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Inicio'),
            selected: rutaActual == '/',
            onTap: () => irARuta(context, '/'),
          ),
          ListTile(
            leading: const Icon(Icons.public_sharp),
            title: const Text('Presión Hidrostática'),
            selected: rutaActual == '/ejercicio1',
            onTap: () => irARuta(context, '/ejercicio1'),
          ),
          ListTile(
            leading: const Icon(Icons.bike_scooter_outlined),
            title: const Text('Aceleración Constante'),
            selected: rutaActual == '/ejercicio2',
            onTap: () => irARuta(context, '/ejercicio2'),
          ),
          ListTile(
            leading: const Icon(Icons.library_music_rounded),
            title: const Text('Ejercicio 3'),
            selected: rutaActual == '/ejercicio3',
            onTap: () => irARuta(context, '/ejercicio3'),
          ),
        ],
      ),
    );
  }
}