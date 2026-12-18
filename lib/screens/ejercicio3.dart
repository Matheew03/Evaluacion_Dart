import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../navigations/myDrawer.dart';
 
class Cancion {
  final String titulo;
  final String artista;
  final String genero;
  final String album;
  final int anio;
  final String duracion;
  final int segundos;
  final int bpm;
  final List<String> premios;
  final String imagen;
 
  Cancion.fromJson(Map<String, dynamic> json)
      : titulo = json['title'],
        artista = json['artist']['name'],
        genero = json['artist']['genre'],
        album = json['album']['title'],
        anio = json['album']['year'],
        duracion = json['duration'],
        segundos = json['duration_seconds'],
        bpm = json['bpm'],
        premios = List<String>.from(json['awards']),
        imagen = json['media']['cover_image'];
}
 
class Ejercicio3 extends StatefulWidget {
  const Ejercicio3({super.key});
 
  @override
  State<Ejercicio3> createState() => _Ejercicio3State();
}
 
class _Ejercicio3State extends State<Ejercicio3> {
  List<Cancion> canciones = [];
  bool cargando = true;
  String error = '';
 
  @override
  void initState() {
    super.initState();
    obtenerCanciones();
  }
 
  Future<void> obtenerCanciones() async {
    try {
      final url = Uri.parse(
        'https://jritsqmet.github.io/web-api/assets/json/musica2.json',
      );
      final respuesta = await http.get(url);
 
      if (respuesta.statusCode == 200) {
        final datos = json.decode(respuesta.body);
        final List lista = datos['musica'];
 
        setState(() {
          canciones = lista.map((item) => Cancion.fromJson(item)).toList();
          cargando = false;
        });
      } else {
        setState(() {
          error = 'Error al cargar los datos';
          cargando = false;
        });
      }
    } catch (e) {
      setState(() {
        error = 'Error de conexión';
        cargando = false;
      });
    }
  }
 
 
  void mostrarInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    String titulo = 'Música';
    Widget cuerpo;
 
    if (cargando) {
      cuerpo = const Center(child: CircularProgressIndicator());
    } else if (error.isNotEmpty) {
      cuerpo = Center(child: Text(error));
    } else {
      cuerpo = ListView.builder(
        itemCount: canciones.length,
        itemBuilder: (context, index) {
          final c = canciones[index];
          return Card(
            child: ListTile(
              leading: Image.network(c.imagen, width: 50),
              title: Text(c.titulo),
              subtitle: Text(c.artista),
              trailing: Text(c.duracion),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalleCancion(cancion: c),
                  ),
                );
              },
            ),
          );
        },
      );
    }
 
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => mostrarInfo(context),
          ),
        ],
      ),
      drawer: const MyDrawer(rutaActual: '/ejercicio3'),
      body: cuerpo,
    );
  }
}
 
class DetalleCancion extends StatelessWidget {
  final Cancion cancion;
  const DetalleCancion({super.key, required this.cancion});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(cancion.titulo)),
      body: ListView(
        children: [
          Text('Álbum: ${cancion.album} (${cancion.anio})'),
          Text('Género: ${cancion.genero}'),
          Text('BPM: ${cancion.bpm}'),
          const Text('Premios:'),
          for (var premio in cancion.premios) Text('- $premio'),
        ],
      ),
    );
  }
}