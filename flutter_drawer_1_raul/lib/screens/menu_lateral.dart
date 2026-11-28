import 'package:flutter/material.dart';

import './screens.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  void _abrirPantalla(BuildContext context, String ruta) {
    Navigator.of(context).pop();
    Navigator.of(context)
        .pushNamedAndRemoveUntil(ruta, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          ListTile(
            title: const Text("Menú principal"),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context)
                  .popUntil(ModalRoute.withName(AppRoutes.home));
            },
          ),
          Ink(
            child: ListTile(
              title: const Text("Foto con Nombre"),
              onTap: () => _abrirPantalla(context, AppRoutes.fotoConNombre),
            ),
          ),
          ListTile(
            title: const Text("3 foto en columna"),
            onTap: () => _abrirPantalla(context, AppRoutes.columnaFotos),
          ),
          ListTile(
            title: const Text("5 iconos"),
            onTap: () => _abrirPantalla(context, AppRoutes.iconos),
          ),
          ListTile(
            title: const Text("5 fotos en columnas"),
            onTap: () => _abrirPantalla(context, AppRoutes.cincoFotos),
          ),
          ListTile(
            title: const Text("Pantalla dividida en 3 con texto"),
            onTap: () => _abrirPantalla(context, AppRoutes.tresTextos),
          ),
          ListTile(
            title: const Text("3 imágenes repetidas"),
            onTap: () => _abrirPantalla(context, AppRoutes.tresImagenes),
          ),
          ListTile(
            title: const Text("Diseño responsive"),
            onTap: () => _abrirPantalla(context, AppRoutes.piramide),
          ),
          ListTile(
            title: const Text("Reto Container"),
            onTap: () => _abrirPantalla(context, AppRoutes.reto),
          ),
          ListTile(
            title: const Text("Botones Contador"),
            onTap: () => _abrirPantalla(context, AppRoutes.contador),
          ),
          ListTile(
            title: const Text("Perfil de Instagram"),
            onTap: () => _abrirPantalla(context, AppRoutes.perfilInstagram),
          ),
          ListTile(
            title: const Text("Colores aleatorios"),
            onTap: () => _abrirPantalla(context, AppRoutes.coloresAleatorios),
          ),
          ListTile(
            title: const Text("Juego de imágenes"),
            onTap: () => _abrirPantalla(context, AppRoutes.juego),
          ),
        ],
      ),
    );
  }
}
