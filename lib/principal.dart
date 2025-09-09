import 'dart:math';

import 'package:flutter/material.dart';
import 'constantes.dart' as cons;

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  Color r1 = cons.azul1;
  Color r2 = cons.azul2;
  Color r3 = cons.azul3;
  Color r4 = cons.azul4;

  List<Color> colores = [
    cons.color_3[0], // Columna 1
    cons.color_3[1], // Columna 2
    cons.color_3[2], // Columna 3
    cons.color_3[3], // Columna 4
  ];

  Color? colorOtros;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          children: [
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                          r1 = randomColor();
                        });
                      },
                      child: Container(
                        color: r1,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                          r2 = randomColor();
                        });
                      },
                      child: Container(
                        color: r2,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                          r3 = randomColor();
                        });
                      },
                      child: Container(
                        color: r3,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                          r4 = randomColor();
                        });
                      },
                      child: Container(
                        color: r4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                        });
                      },
                      child: Container(
                        color: cons.azul1,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul2,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.negro,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul1,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          final tmp = colores[0];
                          colores[0] = colores[3];
                          colores[3] = tmp;
                        });
                      },
                      child: Container(color: colores[0]),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          final tmp = colores[1];
                          colores[1] = colores[2];
                          colores[2] = tmp;
                        });
                      },
                      child: Container(color: colores[1]),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          final tmp = colores[2];
                          colores[2] = colores[1];
                          colores[1] = tmp;
                        });
                      },
                      child: Container(color: colores[2]),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          final tmp = colores[3];
                          colores[3] = colores[0];
                          colores[0] = tmp;
                        });
                      },
                      child: Container(color: colores[3]),
                    ),
                  ),
                ],
              ),
            )
            ,

            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                        });
                      },
                      child: Container(
                        color: cons.azul2,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul3,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul1,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul1,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          colorOtros = randomColor(); // mismo color para las demás
                        });
                      },
                      child: Container(
                        color: cons.azul1, // siempre fijo
                      ),
                    ),
                  ),

                  Expanded(
                    flex: 3,
                    child: Container(
                      color: colorOtros ?? cons.azul2, // gris por defecto
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: colorOtros ?? cons.azul3,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: colorOtros ?? cons.azul4,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell( //Da acción de botón a cualquier widget
                      onTap: () {
                        setState(() {
                          //Cambio de color
                        });
                      },
                      child: Container(
                        color: cons.azul2,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul3,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul1,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: cons.azul1,
                    ),
                  ),
                ],
              ),
            ),

          ],
        )
    );
  }
}

Color randomColor() {
  final Random random = Random();
  return Color(0xFF000000 + random.nextInt(0xFFFFFF));
}