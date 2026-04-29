import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DarkTechCalculator(),
    );
  }
}

class DarkTechCalculator extends StatelessWidget {
  const DarkTechCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌌 Fondo oscuro con gradiente
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF020617),
                  Color(0xFF0F172A),
                  Color(0xFF1E293B),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 💡 Luz decorativa
          Positioned(
            top: -80,
            left: -60,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Positioned(
            bottom: -80,
            right: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.purpleAccent.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),

                // 📟 Pantalla futurista
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white.withOpacity(0.05),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: const Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          "0",
                          style: TextStyle(
                            fontSize: 70,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // 🔘 Botones
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [
                        fila(["AC", "+/-", "%", "÷"], tipo: 1),
                        fila(["7", "8", "9", "×"]),
                        fila(["4", "5", "6", "-"]),
                        fila(["1", "2", "3", "+"]),
                        filaCero(),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget fila(List<String> textos, {int tipo = 0}) {
    return Row(
      children: textos.map((t) => boton(t, tipo: tipo)).toList(),
    );
  }

  Widget filaCero() {
    return Row(
      children: [
        boton("0", doble: true),
        boton("."),
        boton("="),
      ],
    );
  }

  Widget boton(String texto, {bool doble = false, int tipo = 0}) {
    Color fondo = const Color(0xFF0F172A);
    Color textoColor = Colors.white;
    Color borde = Colors.white.withOpacity(0.08);

    if (tipo == 1) {
      fondo = const Color(0xFF1E293B);
    }

    if (["÷", "×", "-", "+", "="].contains(texto)) {
      fondo = const Color(0xFFFB923C); // naranja elegante
      textoColor = Colors.white;
    }

    return Expanded(
      flex: doble ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Container(
          height: 65,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: fondo,
            border: Border.all(color: borde),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(2, 6),
              ),
            ],
          ),
          child: Center(
            child: Text(
              texto,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: textoColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
