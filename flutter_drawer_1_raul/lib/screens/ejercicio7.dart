import 'package:flutter/material.dart';

import './screens.dart';

class Enlace3Imagenes extends StatelessWidget {
  const Enlace3Imagenes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Septima pantalla")),
      drawer: const MenuLateral(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/fotoConNombre.png",
                width: 250,
                height: 150,
              ),
              Image.network(
                "https://images.unsplash.com/photo-1517849845537-4d257902454a?auto=format&fit=crop&w=800&q=80",
                width: 250,
                height: 150,
              ),
              Image.asset(
                "assets/images/fotoConNombre.png",
                width: 250,
                height: 150,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
