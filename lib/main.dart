import 'package:flutter/material.dart';

void main() => runApp(const BoutiqueMoonSweet());

class BoutiqueMoonSweet extends StatelessWidget {
  const BoutiqueMoonSweet({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CatalogoScreen(),
    );
  }
}

class CatalogoScreen extends StatelessWidget {
  const CatalogoScreen({super.key});

  // Reemplaza los enlaces con tus rutas reales de GitHub
  final List<Map<String, String>> productos = const [
    {'titulo': 'Vestido', 'sub': 'Color Rojo Intenso', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/vestidoe.png'},
    {'titulo': 'Chaqueta', 'sub': 'Cuero Sintetico', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/chaqueta.png'},
    {'titulo': 'Falda', 'sub': 'Estilo Juvenil', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldae.png'},
    {'titulo': 'Falda a Cuadros', 'sub': 'La mejor calidad', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/falda.png'},
    {'titulo': 'Falda Larga', 'sub': 'Color negro intenso', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldal.jpg'},
    {'titulo': 'Falda Mezclilla', 'sub': 'Para el dia dia', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldame.png'},
    {'titulo': 'Sudadera', 'sub': 'Otoño - Invierno', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/images.png'},
    {'titulo': 'Top', 'sub': 'Elegante y fresca', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/top.png'},
    // ... Continúa hasta completar las 14
    {'titulo': 'Anillo', 'sub': 'Detalle dorado', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/anillo.png'},
    {'titulo': 'Collar', 'sub': 'Edición limitada', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/collar.png'},
    {'titulo': 'Tenis', 'sub': 'Estilo urbano', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/teni.png'},
    {'titulo': 'Tacones', 'sub': 'Formal', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/tacones.png'},
    {'titulo': 'Bolso', 'sub': 'Cuero genuino', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/bolso.jpg'},
    {'titulo': 'Sombrero', 'sub': 'Protección UV', 'img': 'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/sombrero.jpeg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutique Moon Sweet', 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600)),
        backgroundColor: const Color(0xFFA29BFE), // Morado de la imagen
        centerTitle: true,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        // 2 columnas, 7 filas (se calculan solas al ser 14 items)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.72, // Relación de aspecto para que quepa todo
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          return CardProducto(info: productos[index]);
        },
      ),
    );
  }
}

class CardProducto extends StatelessWidget {
  final Map<String, String> info;
  const CardProducto({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3E5F5), // Color rosita/morado muy claro
        border: Border.all(color: Colors.black, width: 0.8),
      ),
      child: Column(
        children: [
          // Espacio blanco para la imagen
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(6),
              color: Colors.white,
              width: double.infinity,
              child: Image.network(
                info['img']!,
                fit: BoxFit.contain,
                // Si la imagen falla, muestra un icono
                errorBuilder: (context, error, stack) => const Icon(Icons.image_not_supported),
              ),
            ),
          ),
          // Textos en color negro
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              children: [
                Text(info['titulo']!, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black)),
                Text(info['sub']!, 
                  style: const TextStyle(fontSize: 12, color: Colors.black87)),
                const Icon(Icons.star_border, size: 18, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
    );
  }
}