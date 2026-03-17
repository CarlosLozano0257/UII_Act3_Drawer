import 'package:flutter/material.dart';

class MiDrawer extends StatelessWidget {
  const MiDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF121212), // Un negro profundo para el fondo del menú
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // USAMOS ESTE WIDGET PARA EVITAR EL OVERFLOW
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blueAccent, // Color llamativo para que la hamburguesa resalte
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                // AQUÍ VA TU LOGO DE GITHUB
                backgroundImage: NetworkImage('https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/gameshop.jpg'),
              ),
              accountName: const Text(
                'GameShop Digital',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              accountEmail: const Text(
                'Av. Revolución 123 | 656-123-4567\ncontacto@gameshop.com',
                style: TextStyle(fontSize: 12),
              ),
            ),
            
            // LISTTILES CON RUTAS NOMBRADAS
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blueAccent),
              title: const Text('Inicio', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
            ),
            const Divider(color: Colors.white24), // Línea divisora sutil
            ListTile(
              leading: const Icon(Icons.sports_esports, color: Colors.blueAccent),
              title: const Text('Catálogo', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pushNamed(context, '/catalogo'),
            ),
            ListTile(
              leading: const Icon(Icons.card_membership, color: Colors.blueAccent),
              title: const Text('Suscripciones', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pushNamed(context, '/suscripciones'),
            ),
            ListTile(
              leading: const Icon(Icons.upcoming, color: Colors.blueAccent),
              title: const Text('Preventas', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pushNamed(context, '/preventas'),
            ),
          ],
        ),
      ),
    );
  }
}