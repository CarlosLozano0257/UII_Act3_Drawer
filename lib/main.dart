import 'package:flutter/material.dart';
import 'LasPaginas/inicio.dart';
import 'LasPaginas/catalogo.dart';
import 'LasPaginas/suscripciones.dart';
import 'LasPaginas/preventas.dart';

void main() => runApp(const GameShopApp());

class GameShopApp extends StatelessWidget {
  const GameShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GameShop Studio',
      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/catalogo': (context) => const Catalogo(),
        '/suscripciones': (context) => const Suscripciones(),
        '/preventas': (context) => const Preventas(),
      },
    );
  }
}