import 'package:flutter/material.dart';

void main() => runApp(const AppRestaurante());

class AppRestaurante extends StatelessWidget {
  const AppRestaurante({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const RestauranteFilasColumnas(),
    );
  }
}

class RestauranteFilasColumnas extends StatelessWidget {
  const RestauranteFilasColumnas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo ligeramente crema para estilo antiguo/italiano
      backgroundColor: const Color(0xFFFDFCF0), 
      appBar: AppBar(
        title: const Text(
          "RESTAURANTE ROMA",
          style: TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF2D5A27), // Verde Bandera Italiano
        actions: const [
          Icon(Icons.shopping_cart_outlined, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            // Primera Fila: Desayunos y Comidas
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _crearContenedor(const Color(0xFFBC2F32), "Almuerzos", Icons.wb_sunny_outlined)),
                  const SizedBox(width: 15),
                  Expanded(child: _crearContenedor(const Color(0xFFE9C46A), "Comidas", Icons.restaurant)),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Segunda Fila: Cenas y Postres
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _crearContenedor(const Color(0xFF264653), "Cenas", Icons.nightlight_round)),
                  const SizedBox(width: 15),
                  Expanded(child: _crearContenedor(const Color(0xFFF4A261), "Postres", Icons.icecream_outlined)),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Tercera Fila: Bebidas y Reservaciones
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _crearContenedor(const Color(0xFF457B9D), "Bebidas", Icons.local_bar)),
                  const SizedBox(width: 15),
                  Expanded(child: _crearContenedor(const Color(0xFF6D597A), "Reservas", Icons.event_available)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Función actualizada para incluir ICONOS
  Widget _crearContenedor(Color color, String titulo, IconData icono) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20), // Bordes más redondeados
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, color: Colors.white, size: 40),
          const SizedBox(height: 10),
          Text(
            titulo,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}