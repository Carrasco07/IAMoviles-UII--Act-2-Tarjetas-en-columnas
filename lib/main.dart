import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const MuebleriaHome(),
    );
  }
}

class MuebleriaHome extends StatelessWidget {
  const MuebleriaHome({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de datos con tus URLs de GitHub
    final List<Map<String, String>> secciones = [
      {
        'titulo': 'Muebleria Carrasco', 
        'sub': 'Calidad y elegancia para tu hogar.',
        'img': 'https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/logo.PNG'
      },
      {
        'titulo': 'Catálogo', 
        'sub': 'Explora nuestra colección 2026.',
        'img': 'https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/sof.jfif'
      },
      {
        'titulo': 'Empleados', 
        'sub': 'Gestión de personal y nómina.',
        'img': 'https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/emple1.jfif'
      },
      {
        'titulo': 'Sucursales', 
        'sub': 'Encuentra tu tienda más cercana.',
        'img': 'https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/sucursales1.jfif'
      },
      {
        'titulo': 'Servicios', 
        'sub': 'Mantenimiento, armado y envíos.',
        'img': 'https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/servicio1.jfif'
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: const Text('Mueblería Carrasco'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        itemCount: secciones.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 12),
            color: const Color(0xFF455A64), // Azul grisáceo (BlueGrey 700)
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                // ESPACIO DE IMAGEN (RECUADRO ROJO ANTERIOR)
                leading: Container(
                  width: 80, // Tamaño medianamente grande
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white10,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      secciones[index]['img']!,
                      fit: BoxFit.cover,
                      // Indicador de carga mientras baja la imagen
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white24));
                      },
                      // En caso de que el link falle
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, color: Colors.white24),
                    ),
                  ),
                ),
                title: Text(
                  secciones[index]['titulo']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                subtitle: Text(
                  secciones[index]['sub']!,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                // SIN ICONO DERECHO (RECUADRO AZUL ANTERIOR)
                onTap: () {
                  print('Abriendo: ${secciones[index]['titulo']}');
                },
              ),
            ),
          );
        },
      ),
    );
  }
}