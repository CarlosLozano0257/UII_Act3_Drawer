import 'package:flutter/material.dart';
import '../Widgets/mi_drawer.dart';

class Preventas extends StatelessWidget {
  const Preventas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fondo Blanco
      appBar: AppBar(
        title: const Text("Próximos Lanzamientos", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrangeAccent, // Color vibrante para preventas
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const MiDrawer(),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Imagen centrada de 200x200 desde GitHub
              Image.network(
                'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/preventa.jpg',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 30),
              const Text(
                "APARTA TU JUEGO",
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.deepOrangeAccent
                ),
              ),
              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Sé el primero en jugar los títulos más esperados del año. ¡Asegura tu preventa hoy!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}