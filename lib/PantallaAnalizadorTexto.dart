// Importamos los paquetes necesarios de Flutter
import 'package:flutter/material.dart';

// =============================================================================
// PANTALLA ANALIZADOR DE TEXTO
// =============================================================================

/// Pantalla para analizar texto y contar caracteres, palabras, líneas y más
class PantallaAnalizadorTexto extends StatefulWidget {
  const PantallaAnalizadorTexto({super.key});

  @override
  _PantallaAnalizadorTextoState createState() =>
      _PantallaAnalizadorTextoState();
}

class _PantallaAnalizadorTextoState extends State<PantallaAnalizadorTexto> {
  final TextEditingController _textController = TextEditingController();
  int _caracteres = 0;
  int _palabras = 0;
  int _lineas = 0;
  int _oraciones = 0;
  int _espacios = 0;
  String _palabraMasLarga = '';

  /// Método para analizar el texto y contar caracteres, palabras y líneas
  void _analizarTexto() {
    final String texto = _textController.text;

    if (texto.isEmpty) {
      _limpiarResultados();
      return;
    }

    setState(() {
      // Contar caracteres (incluyendo espacios)
      _caracteres = texto.length;

      // Contar palabras: elimina espacios al inicio/final y divide por espacios
      _palabras = texto.trim().isEmpty
          ? 0
          : texto.trim().split(RegExp(r'\s+')).length;

      // Contar líneas: divide por saltos de línea
      _lineas = texto.isEmpty ? 0 : texto.split('\n').length;

      // Contar oraciones (separadas por . ! ?)
      _oraciones = texto
          .split(RegExp(r'[.!?]+'))
          .where((s) => s.trim().isNotEmpty)
          .length;

      // Contar espacios
      _espacios = ' '.allMatches(texto).length;

      // Encontrar la palabra más larga
      _palabraMasLarga = _encontrarPalabraMasLarga(texto);
    });
  }

  /// Encuentra la palabra más larga en el texto
  String _encontrarPalabraMasLarga(String texto) {
    // Divide el texto en palabras, removiendo puntuación
    List<String> palabras = texto.split(RegExp(r'\s+'));
    String palabraMasLarga = '';

    for (String palabra in palabras) {
      // Remover caracteres no alfabéticos al inicio y final
      String palabraLimpia = palabra.replaceAll(
        RegExp(r'^[^a-zA-ZáéíóúÁÉÍÓÚñÑ]+|[^a-zA-ZáéíóúÁÉÍÓÚñÑ]+$'),
        '',
      );
      if (palabraLimpia.length > palabraMasLarga.length) {
        palabraMasLarga = palabraLimpia;
      }
    }

    return palabraMasLarga.isNotEmpty ? palabraMasLarga : 'Ninguna';
  }

  /// Limpia todos los resultados
  void _limpiarResultados() {
    setState(() {
      _caracteres = 0;
      _palabras = 0;
      _lineas = 0;
      _oraciones = 0;
      _espacios = 0;
      _palabraMasLarga = '';
    });
  }

  /// Limpia el texto y los resultados
  void _limpiarTodo() {
    setState(() {
      _textController.clear();
      _limpiarResultados();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analizador de Texto'),
        backgroundColor: Colors.green,
        actions: [
          // Botón para limpiar todo
          IconButton(
            onPressed: _limpiarTodo,
            icon: const Icon(Icons.clear_all),
            tooltip: 'Limpiar todo',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Área de texto expandible
            Expanded(
              child: TextField(
                controller: _textController,
                maxLines: null, // Permite múltiples líneas
                expands: true, // Expande para llenar el espacio disponible
                decoration: const InputDecoration(
                  labelText: 'Ingresa tu texto aquí...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                  hintText: 'Escribe o pega tu texto para analizarlo...',
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _analizarTexto,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('Analizar Texto'),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _limpiarTodo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 20,
                    ),
                  ),
                  child: const Text('Limpiar'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Panel de resultados - Solo se muestra si hay texto analizado
            if (_caracteres > 0) ...[
              _buildPanelResultados(),
            ] else ...[
              _buildInfoAnalizador(),
            ],
          ],
        ),
      ),
    );
  }

  /// Widget para mostrar el panel de resultados
  Widget _buildPanelResultados() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Resultados del Análisis:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // Métricas principales en dos columnas
            Row(
              children: [
                Expanded(
                  child: _buildMetrica(
                    'Caracteres',
                    _caracteres.toString(),
                    Icons.text_fields,
                  ),
                ),
                Expanded(
                  child: _buildMetrica(
                    'Palabras',
                    _palabras.toString(),
                    Icons.short_text,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildMetrica(
                    'Líneas',
                    _lineas.toString(),
                    Icons.format_line_spacing,
                  ),
                ),
                Expanded(
                  child: _buildMetrica(
                    'Oraciones',
                    _oraciones.toString(),
                    Icons.article,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildMetrica(
                    'Espacios',
                    _espacios.toString(),
                    Icons.space_bar,
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Palabra más larga',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _palabraMasLarga,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '(${_palabraMasLarga.length} caracteres)',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Estadísticas adicionales
            const SizedBox(height: 15),
            _buildEstadisticasAdicionales(),
          ],
        ),
      ),
    );
  }

  /// Widget reusable para mostrar cada métrica
  Widget _buildMetrica(String titulo, String valor, IconData icono) {
    return Column(
      children: [
        Icon(icono, size: 24, color: Colors.green),
        const SizedBox(height: 5),
        Text(titulo, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(
          valor,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  /// Widget para estadísticas adicionales
  Widget _buildEstadisticasAdicionales() {
    double promedioPalabrasPorOracion = _oraciones > 0
        ? _palabras / _oraciones
        : 0;
    double promedioCaracteresPorPalabra = _palabras > 0
        ? _caracteres / _palabras
        : 0;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          const Text(
            'Estadísticas Adicionales:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildEstadistica(
                'Prom. palabras/oración',
                promedioPalabrasPorOracion.toStringAsFixed(1),
              ),
              _buildEstadistica(
                'Prom. caracteres/palabra',
                promedioCaracteresPorPalabra.toStringAsFixed(1),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Widget para estadísticas individuales
  Widget _buildEstadistica(String titulo, String valor) {
    return Column(
      children: [
        Text(titulo, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        Text(
          valor,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  /// Widget para información educativa del analizador
  Widget _buildInfoAnalizador() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Analizador de Texto',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Esta herramienta te permite analizar cualquier texto y obtener '
              'estadísticas detalladas como:',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            // CORRECCIÓN: Usar widgets directamente en lugar de llamar a un método
            const _ItemInfo(texto: '• Número total de caracteres'),
            const _ItemInfo(texto: '• Cantidad de palabras'),
            const _ItemInfo(texto: '• Número de líneas'),
            const _ItemInfo(texto: '• Cantidad de oraciones'),
            const _ItemInfo(texto: '• Espacios en blanco'),
            const _ItemInfo(texto: '• Palabra más larga'),
            const SizedBox(height: 8),
            Text(
              '¡Escribe o pega tu texto arriba y haz clic en "Analizar Texto"!',
              style: TextStyle(
                fontSize: 12,
                fontStyle: FontStyle.italic,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CORRECCIÓN: Crear una clase Widget separada para los items de información
class _ItemInfo extends StatelessWidget {
  final String texto;

  const _ItemInfo({required this.texto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(texto, style: const TextStyle(fontSize: 13)),
    );
  }
}
