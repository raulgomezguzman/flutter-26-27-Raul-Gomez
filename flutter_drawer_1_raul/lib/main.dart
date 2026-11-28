import 'package:flutter/material.dart';

import 'screens/screens.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFF51404A);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF2DDE5),
          foregroundColor: textColor,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
          bodyMedium: TextStyle(fontSize: 18, color: textColor),
        ),
      ),

      home: const HomeScreen(),

      routes: {
        AppRoutes.fotoConNombre: (_) => const EnlaceFotoConNombre(),
        AppRoutes.columnaFotos: (_) => const EnlaceColumnaFotos(),
        AppRoutes.iconos: (_) => const EnlaceIconos(),
        AppRoutes.cincoFotos: (_) => const Enlace5Fotos(),
        AppRoutes.tresTextos: (_) => const Enlace3Textos(),
        AppRoutes.tresImagenes: (_) => const Enlace3Imagenes(),
        AppRoutes.piramide: (_) => const EnlacePiramide(),
        AppRoutes.reto: (_) => const EnlaceReto(),
        AppRoutes.contador: (_) => const EnlaceContador(),
        AppRoutes.perfilInstagram: (_) => const PerfilInstagram(),
        AppRoutes.coloresAleatorios: (_) => const ColoresAleatorios(),
        AppRoutes.juego: (_) => const Juego(),
      },
    );
  }
}
