import 'package:flutter/material.dart';
import '../navigations/myDrawer.dart';
 
class Ejercicio1 extends StatelessWidget {
  Ejercicio1({super.key});
 
  final TextEditingController profundidadController = TextEditingController();
  final TextEditingController fluidoController = TextEditingController();
  final TextEditingController gravedadController = TextEditingController();
 
  void mostrarAlerta(BuildContext context, String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(titulo),
          content: Text(mensaje),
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
 
  void calcular(BuildContext context) {
    final String textoProfundidad = profundidadController.text.trim();
    final String textoFluido = fluidoController.text.trim().toLowerCase();
    final String textoGravedad = gravedadController.text.trim();
 
    // 1. Validar profundidad
    if (textoProfundidad.isEmpty) {
      mostrarAlerta(context, 'Error', 'La profundidad no puede estar vacía.');
      return;
    }
 
    if (double.tryParse(textoProfundidad) == null) {
      mostrarAlerta(context, 'Error', 'La profundidad debe ser numérica.');
      return;
    }
 
    final double profundidad = double.parse(textoProfundidad);
    if (profundidad < 0) {
      mostrarAlerta(context, 'Error', 'La profundidad no puede ser negativa.');
      return;
    }
 
    // 2. Validar fluido y obtener densidad (kg/m³)
    if (textoFluido.isEmpty) {
      mostrarAlerta(context, 'Error', 'El fluido no puede estar vacío.');
      return;
    }
 
    double densidad;
    switch (textoFluido) {
      case 'agua':
        densidad = 1000;
      case 'mar':
        densidad = 1025;
      case 'aceite':
        densidad = 920;
      case 'mercurio':
        densidad = 13600;
      default:
        mostrarAlerta(context, 'Error', 'Fluido no válido.');
        return;
    }
 
    // 3. Validar gravedad (opcional: si está vacía, usar 9.81)
    double gravedad = 9.81;
    if (textoGravedad.isNotEmpty) {
      if (double.tryParse(textoGravedad) == null) {
        mostrarAlerta(context, 'Error', 'La gravedad debe ser numérica.');
        return;
      }
 
      gravedad = double.parse(textoGravedad);
      if (gravedad <= 0) {
        mostrarAlerta(context, 'Error', 'La gravedad debe ser mayor a 0.');
        return;
      }
    }
 
    // 4. Calcular presiones
    final double presionHidrostatica = densidad * gravedad * profundidad;
    final double presionAbsoluta = 101325 + presionHidrostatica;
    final double presionAtm = presionAbsoluta / 101325;
 
    // 5. Mostrar resultado con dos decimales
    mostrarAlerta(
      context,
      'Resultado',
      'Presión hidrostática: ${presionHidrostatica.toStringAsFixed(2)} Pa\n'
      'Presión absoluta: ${presionAbsoluta.toStringAsFixed(2)} Pa\n'
      'Presión absoluta: ${presionAtm.toStringAsFixed(2)} atm',
    );
  }
 
  void limpiar() {
    profundidadController.clear();
    fluidoController.clear();
    gravedadController.clear();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presión Hidrostática'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => mostrarAlerta(
              context,
              'Ejercicios de Programación',
              'Programador: Mathew Ariel Castro Carrasco\n'
              'Carrera: Tecnología en Desarrollo de Software',
            ),
          ),
        ],
      ),
      drawer: const MyDrawer(rutaActual: '/ejercicio1'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text('Presión Hidrostática y Absoluta'),
            TextField(
              controller: profundidadController,
              decoration: const InputDecoration(labelText: 'Profundidad (m)'),
            ),
            TextField(
              controller: fluidoController,
              decoration: const InputDecoration(
                labelText: 'Fluido (agua, mar, aceite o mercurio)',
              ),
            ),
            TextField(
              controller: gravedadController,
              decoration: const InputDecoration(
                labelText: 'Gravedad m/s² (opcional, 9.81)',
              ),
            ),
            FilledButton(
              onPressed: () => calcular(context),
              child: const Text('Calcular'),
            ),
            OutlinedButton(
              onPressed: limpiar,
              child: const Text('Limpiar'),
            ),
          ],
        ),
      ),
    );
  }
}