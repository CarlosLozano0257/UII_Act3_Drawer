import 'package:flutter/material.dart';
import '../Widgets/mi_drawer.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // CAMBIO A BLANCO
      appBar: AppBar(
        title: const Text("GameShop Home", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent, 
        iconTheme: const IconThemeData(color: Colors.white), // Hamburguesa blanca sobre azul
      ),
      drawer: const MiDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/rblxlogo.jpg',
              width: 200, height: 200,
            ),
            const SizedBox(height: 20),
            const Text(
              "BIENVENIDO A GAMESHOP", 
              style: TextStyle(color: Colors.black87, fontSize: 22, fontWeight: FontWeight.bold)
            ),
            const Text(
              "Tu tienda digital favorita", 
              style: TextStyle(color: Colors.grey, fontSize: 16)
            ),
          ],
        ),
      ),
    );
  }
}