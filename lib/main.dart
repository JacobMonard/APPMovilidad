// Importa las librerías necesarias de Flutter.
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// El punto de entrada de tu aplicación.
void main() {
  runApp(const AppMovilidadApp());
}

// Clase principal que define la aplicación.
class AppMovilidadApp extends StatelessWidget {
  const AppMovilidadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título de la app en la barra de tareas.
      title: 'AppMovilidad',
      // Define el tema de la aplicación.
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      // La pantalla inicial de la aplicación.
      home: const AppMovilidadLayout(),
    );
  }
}

// La pantalla principal de la aplicación.
class AppMovilidadLayout extends StatelessWidget {
  const AppMovilidadLayout({super.key});

  // Lista de enlaces equivalente a tu runt_links de Kivy.
  final List<Map<String, String>> runtLinks = const [
    {'text': 'Página RUNT Oficial', 'url': 'https://www.runt.gov.co', 'icon': 'assets/images/runt_oficial.png'},
    {'text': 'Módulo Vehículos', 'url': 'https://www.runt.gov.co/actores/ciudadano/consulta-de-vehiculos-por-placa', 'icon': 'assets/images/vehiculos.png'},
    {'text': 'Módulo Ciudadano - Licencias', 'url': 'https://www.runt.gov.co/actores/ciudadano/consulta-por-tipo-de-documento', 'icon': 'assets/images/licencia.png'},
    {'text': 'Módulo Actualización Datos RUNT', 'url': 'https://www.runt.gov.co/actores/ciudadano/actualizacion-de-datos-en-runt', 'icon': 'assets/images/actualizacion.png'},
    {'text': 'Módulo Historial Vehicular', 'url': 'https://www.runt.gov.co/actores/ciudadano/consulta-historico-vehicular', 'icon': 'assets/images/historial.png'},
    {'text': 'Módulo Historial Conductor', 'url': 'https://www.runt.gov.co/actores/ciudadano/consulta-historico-conductor', 'icon': 'assets/images/conductor.png'},
    {'text': 'Consultar Multas y Comparendos (SIMIT)', 'url': 'https://www.fcm.org.co/simit/#/home-public', 'icon': 'assets/images/multa.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra de navegación superior.
      appBar: AppBar(
        title: const Text('AppMovilidad'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 30, 96, 150),
      ),
      // Cuerpo de la aplicación.
      body: Stack(
        children: [
          // Imagen de fondo.
          Positioned.fill(
            child: Image.asset(
              'assets/images/fondo_vehiculos.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Contenido principal (lista de tarjetas).
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ListView.builder(
                itemCount: runtLinks.length,
                itemBuilder: (context, index) {
                  final link = runtLinks[index];
                  return Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: InkWell(
                      onTap: () async {
                        final Uri url = Uri.parse(link['url']!);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url);
                        } else {
                          throw 'No se pudo abrir la URL: ${link['url']}';
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            // Ícono.
                            Image.asset(
                              link['icon']!,
                              width: 40,
                              height: 40,
                            ),
                            const SizedBox(width: 10),
                            // Texto.
                            Expanded(
                              child: Text(
                                link['text']!,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}