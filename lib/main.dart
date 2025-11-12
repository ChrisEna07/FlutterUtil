// Importamos los paquetes necesarios de Flutter
import 'package:flutter/material.dart';

// Importamos todas las pantallas de utilidades desde la carpeta pantallas
import 'PantallaCalculadoraIMC.dart';
import 'PantallaAnalizadorTexto.dart';
import 'PantallaConversorTemperatura.dart';
import 'PantallaConversorFibonacci.dart';
import 'PantallaGeneradorPassword.dart';

// Función principal que inicia la aplicación Flutter
void main() {
  // runApp es la función que inicia Flutter y recibe el widget principal
  runApp(const MyApp());
}

// Widget principal de la aplicación que configura el tema y la estructura básica
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor con key opcional

  @override
  Widget build(BuildContext context) {
    // MaterialApp es el widget que configura toda la aplicación Flutter
    return MaterialApp(
      title: 'Utilidades App', // Título de la aplicación
      theme: ThemeData(
        // Configuramos el esquema de colores usando Material Design 3
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple, // Color base para generar la paleta
          brightness: Brightness.dark, // Usamos tema oscuro
        ),
        useMaterial3: true, // Habilitamos Material Design 3
      ),
      home: const MainMenu(), // Pantalla inicial de la aplicación
      debugShowCheckedModeBanner: false, // Oculta la etiqueta de debug
    );
  }
}

// Widget para el menú principal de la aplicación
class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica de una pantalla Material Design
    return Scaffold(
      // AppBar es la barra superior de la aplicación
      appBar: AppBar(
        title: const Text(
          'Utilidades App',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        // Color de fondo que coincide con el tema
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        elevation: 0, // Sin sombra para un look más plano y moderno
      ),
      // Cuerpo de la pantalla
      body: Container(
        // Fondo con gradiente para un diseño moderno
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primaryContainer,
              Theme.of(context).colorScheme.background,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0), // Espaciado interno
          // GridView para organizar los botones en cuadrícula
          child: GridView.count(
            crossAxisCount: 2, // 2 columnas en la cuadrícula
            crossAxisSpacing: 20, // Espacio horizontal entre elementos
            mainAxisSpacing: 20, // Espacio vertical entre elementos
            children: [
              // Cada _buildMenuCard crea un botón del menú
              _buildMenuCard(
                context,
                'Calculadora IMC',
                Icons.monitor_weight,
                Colors.blue,
                // Función que se ejecuta al hacer tap - navega a la pantalla correspondiente
                () =>
                    _navigateToScreen(context, const PantallaCalculadoraIMC()),
              ),
              _buildMenuCard(
                context,
                'Analizador de Texto',
                Icons.analytics,
                Colors.green,
                () =>
                    _navigateToScreen(context, const PantallaAnalizadorTexto()),
              ),
              _buildMenuCard(
                context,
                'Conversor Temperatura',
                Icons.thermostat,
                Colors.orange,
                () => _navigateToScreen(
                  context,
                  const PantallaConversorTemperatura(),
                ),
              ),
              _buildMenuCard(
                context,
                'Conversor Fibonacci',
                Icons.functions,
                Colors.purple,
                () => _navigateToScreen(
                  context,
                  const PantallaConversorFibonacci(),
                ),
              ),
              _buildMenuCard(
                context,
                'Generador Password',
                Icons.security,
                Colors.red,
                () => _navigateToScreen(
                  context,
                  const PantallaGeneradorPassword(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Método para construir cada tarjeta del menú
  Widget _buildMenuCard(
    BuildContext context,
    String title, // Título de la tarjeta
    IconData icon, // Icono a mostrar
    Color color, // Color principal de la tarjeta
    VoidCallback onTap, // Función a ejecutar al hacer tap
  ) {
    return Card(
      elevation: 4, // Sombra suave para efecto de elevación
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // Esquinas redondeadas
      ),
      // InkWell proporciona efecto de ripple al hacer tap
      child: InkWell(
        onTap: onTap, // Ejecuta la función proporcionada al hacer tap
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            // Gradiente de color para diseño moderno
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(
                  0.7,
                ), // Color más transparente arriba-izquierda
                color.withOpacity(0.9), // Color más opaco abajo-derecha
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // Centra el contenido verticalmente
            children: [
              Icon(
                icon,
                size: 40,
                color: Colors.white, // Icono blanco para contraste
              ),
              const SizedBox(height: 10), // Espacio entre icono y texto
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Método para navegar a diferentes pantallas
  void _navigateToScreen(BuildContext context, Widget screen) {
    // Navigator.push navega a una nueva pantalla
    Navigator.push(
      context,
      // MaterialPageRoute crea una transición de pantalla con animación Material Design
      MaterialPageRoute(builder: (context) => screen),
    );
  }
}
