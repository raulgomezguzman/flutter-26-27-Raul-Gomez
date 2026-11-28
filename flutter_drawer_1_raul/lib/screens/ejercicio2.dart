import 'package:flutter/material.dart';

import './screens.dart';

class EnlaceFotoConNombre extends StatelessWidget {
  const EnlaceFotoConNombre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Segunda pantalla")),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/images/fotoConNombre.png",
              width: 250,
              height: 250,
            ),
            Text("Raúl Gómez Guzmán"),
          ],
        ),
      ),
    );
  }
}
