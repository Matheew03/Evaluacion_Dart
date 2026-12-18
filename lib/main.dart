import 'package:flutter/material.dart';
import 'navigations/myDrawer.dart';
import 'screens/ejercicio1.dart';
import 'screens/ejercicio2.dart';
import 'screens/ejercicio3.dart';
 
void main() {
  runApp(const MainApp());
}
 
class MainApp extends StatelessWidget {
  const MainApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/ejercicio1': (context) => Ejercicio1(),
        '/ejercicio2': (context) => Ejercicio2(),
        '/ejercicio3': (context) => const Ejercicio3(),
      },
    );
  }
}
 
class Inicio extends StatelessWidget {
  const Inicio({super.key});
 
  void mostrarInformacion(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ejercicios de Programación'),
          content: const Text(
            'Programador: Mathew Ariel Castro Carrasco\n'
            'Carrera: Tecnología en Desarrollo de Software',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => mostrarInformacion(context),
          ),
        ],
      ),
      drawer: const MyDrawer(rutaActual: '/'),
      body: const Center(
        child: Text('Pantalla de Inicio'),
      ),
    );
  }
}