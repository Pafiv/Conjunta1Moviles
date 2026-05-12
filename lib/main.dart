import 'package:flutter/material.dart';
import 'views/vista_heladeria.dart';
import 'views/vista_nota_venta_helado.dart';

void main() {
  runApp(const HeladeriaApp());
}

class HeladeriaApp extends StatelessWidget {
  const HeladeriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Heladería',

      initialRoute: '/heladeria',

      routes: {
        '/heladeria': (context) => const VistaHeladeria(),
        '/notaVentaHelado': (context) => const VistaNotaVentaHelado(),
      },

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF7FA),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.pinkAccent,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pinkAccent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color.fromARGB(205, 50, 168, 222),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}