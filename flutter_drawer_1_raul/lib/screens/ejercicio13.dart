import 'package:flutter/material.dart';

import 'dart:math';
import 'dart:async';

import 'menu_lateral.dart';

class Juego extends StatefulWidget {
  const Juego({super.key});

  @override
  State<Juego> createState() => _JuegoState();
}

class _JuegoState extends State<Juego> {
  int points = 0;
  int timeLeft = 3;

  double x = 0;
  double y = 0;

  double screenWidth = 0;
  double screenHeight = 0;

  late Timer _timer;
  bool started = false;

  void randomPosition() {
    Random random = Random();

    double maxX = screenWidth > 100 ? screenWidth - 100 : 0;
    double maxY = screenHeight > 100 ? screenHeight - 100 : 0;

    x = random.nextDouble() * maxX;
    y = random.nextDouble() * maxY;
  }

  void timer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        timeLeft--;

        if (timeLeft == 0) {
          points -= 2;
          randomPosition();
          timeLeft = 3;
        }
      });
    });
  }

  void onImageTap() {
    setState(() {
      points++;
      randomPosition();
      timeLeft = 3;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Decimo Tercera pantalla')),
      drawer: const MenuLateral(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Puntos: $points', style: const TextStyle(fontSize: 25)),
                Text('Tiempo: $timeLeft', style: const TextStyle(fontSize: 25)),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                screenWidth = constraints.maxWidth;
                screenHeight = constraints.maxHeight;

                if (!started) {
                  randomPosition();
                  timer();
                  started = true;
                } else {
                  x = x.clamp(0.0, screenWidth > 100 ? screenWidth - 100 : 0);
                  y = y.clamp(0.0, screenHeight > 100 ? screenHeight - 100 : 0);
                }

                return Stack(
                  children: [
                    Positioned(
                      left: x,
                      top: y,
                      child: GestureDetector(
                        onTap: onImageTap,
                        child: Image.asset(
                          'assets/images/fotoConNombre.png',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
