import 'package:flutter/material.dart';
import '../Widgets/mi_drawer.dart';

class Suscripciones extends StatelessWidget {
  const Suscripciones({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fondo Blanco
      appBar: AppBar(
        title: const Text("Suscripciones Digitales", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.indigo, // Color sólido para resaltar la hamburguesa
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
                'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/suscripcion.jpg',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 30),
              const Text(
                "MEMBRESÍAS Y PASES",
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.indigo
                ),
              ),
              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Consigue acceso a Game Pass, PS Plus y Nintendo Online al mejor precio.",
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