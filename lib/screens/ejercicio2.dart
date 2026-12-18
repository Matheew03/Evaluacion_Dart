import 'package:flutter/material.dart';
import '../navigations/myDrawer.dart';
 
class Ejercicio2 extends StatelessWidget {
  Ejercicio2({super.key});
 
  final TextEditingController viController = TextEditingController();
  final TextEditingController aceleracionController = TextEditingController();
  final TextEditingController tiempoController = TextEditingController();
 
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
    final String textoVi = viController.text.trim();
    final String textoAceleracion = aceleracionController.text.trim();
    final String textoTiempo = tiempoController.text.trim();
 
    // 1. Validar velocidad inicial
    if (textoVi.isEmpty) {
      mostrarAlerta(
        context,
        'Error',
        'La velocidad inicial no puede estar vacía.',
      );
      return;
    }
 
    if (double.tryParse(textoVi) == null) {
      mostrarAlerta(
        context,
        'Error',
        'La velocidad inicial debe ser numérica.',
      );
      return;
    }
 
    // 2. Validar aceleración
    if (textoAceleracion.isEmpty) {
      mostrarAlerta(context, 'Error', 'La aceleración no puede estar vacía.');
      return;
    }
 
    if (double.tryParse(textoAceleracion) == null) {
      mostrarAlerta(context, 'Error', 'La aceleración debe ser numérica.');
      return;
    }
 
    // 3. Validar tiempo
    if (textoTiempo.isEmpty) {
      mostrarAlerta(context, 'Error', 'El tiempo no puede estar vacío.');
      return;
    }
 
    if (double.tryParse(textoTiempo) == null) {
      mostrarAlerta(context, 'Error', 'El tiempo debe ser numérico.');
      return;
    }
 
    final double vi = double.parse(textoVi);
    final double a = double.parse(textoAceleracion);
    final double t = double.parse(textoTiempo);
 
    if (t <= 0) {
      mostrarAlerta(
        context,
        'Error',
        'Error: el tiempo debe ser mayor a 0.',
      );
      return;
    }
 
    // 4. Determinar estado del movimiento
    String estado;
    if (a > 0) {
      estado = 'Acelerando';
    } else if (a < 0) {
      estado = 'Frenando';
    } else {
      estado = 'Velocidad constante';
    }
 
    // 5. Calcular velocidad final
    final double vf = vi + a * t;
 
    // 6. Caso especial: frenando y velocidad final negativa
    if (a < 0 && vf < 0) {
      final double tiempoFrenado = -vi / a;
      final double distanciaDetencion = (vi * vi) / (2 * a.abs());
 
      mostrarAlerta(
        context,
        'El objeto se detuvo antes de ese tiempo',
        'Estado: $estado\n'
        'Tiempo de frenado: ${tiempoFrenado.toStringAsFixed(2)} s\n'
        'Distancia hasta detenerse: ${distanciaDetencion.toStringAsFixed(2)} m',
      );
      return;
    }
 
    // 7. Caso normal: calcular distancia recorrida y mostrar resultado
    final double distancia = vi * t + 0.5 * a * t * t;
 
    mostrarAlerta(
      context,
      'Resultado',
      'Velocidad final: ${vf.toStringAsFixed(2)} m/s\n'
      'Distancia recorrida: ${distancia.toStringAsFixed(2)} m\n'
      'Estado: $estado',
    );
  }
 
  void limpiar() {
    viController.clear();
    aceleracionController.clear();
    tiempoController.clear();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aceleración Constante'),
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
      drawer: const MyDrawer(rutaActual: '/ejercicio2'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text('Movimiento con Aceleración Constante'),
            TextField(
              controller: viController,
              decoration: const InputDecoration(
                labelText: 'Velocidad inicial (m/s)',
              ),
            ),
            TextField(
              controller: aceleracionController,
              decoration: const InputDecoration(
                labelText: 'Aceleración (m/s²)',
              ),
            ),
            TextField(
              controller: tiempoController,
              decoration: const InputDecoration(
                labelText: 'Tiempo (s)',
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