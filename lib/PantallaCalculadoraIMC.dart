// Importamos los paquetes necesarios de Flutter
import 'package:flutter/material.dart';

// =============================================================================
// PANTALLA CALCULADORA DE ÍNDICE DE MASA CORPORAL (IMC)
// =============================================================================

/// Pantalla para calcular el Índice de Masa Corporal
/// Fórmula: IMC = peso (kg) / altura (m)²
class PantallaCalculadoraIMC extends StatefulWidget {
  const PantallaCalculadoraIMC({super.key});

  @override
  _PantallaCalculadoraIMCState createState() => _PantallaCalculadoraIMCState();
}

class _PantallaCalculadoraIMCState extends State<PantallaCalculadoraIMC> {
  // Controladores para los campos de texto
  final TextEditingController _pesoController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();

  // Variables de estado para almacenar los resultados
  double _imc = 0.0;
  String _categoria = '';

  /// Método para calcular el IMC basado en peso y altura
  void _calcularIMC() {
    // double.tryParse convierte texto a número, si no puede devuelve null
    final double peso = double.tryParse(_pesoController.text) ?? 0;
    final double altura = double.tryParse(_alturaController.text) ?? 0;

    // Validamos que los valores sean positivos
    if (peso > 0 && altura > 0) {
      setState(() {
        // Fórmula del IMC: peso dividido por altura al cuadrado
        _imc = peso / (altura * altura);
        _categorizarIMC(); // Clasifica el IMC en categorías
      });
    } else {
      // Si los valores no son válidos, mostramos un mensaje de error
      _mostrarError('Por favor ingresa valores válidos para peso y altura');
    }
  }

  /// Método para categorizar el IMC según estándares de salud de la OMS
  void _categorizarIMC() {
    if (_imc < 18.5) {
      _categoria = 'Bajo peso';
    } else if (_imc < 25) {
      _categoria = 'Peso normal';
    } else if (_imc < 30) {
      _categoria = 'Sobrepeso';
    } else if (_imc < 35) {
      _categoria = 'Obesidad Grado I';
    } else if (_imc < 40) {
      _categoria = 'Obesidad Grado II';
    } else {
      _categoria = 'Obesidad Grado III';
    }
  }

  /// Muestra un mensaje de error temporal
  void _mostrarError(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Limpia todos los campos y resultados
  void _limpiarCampos() {
    setState(() {
      _pesoController.clear();
      _alturaController.clear();
      _imc = 0.0;
      _categoria = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora IMC'),
        backgroundColor: Colors.blue,
        actions: [
          // Botón para limpiar todos los campos
          IconButton(
            onPressed: _limpiarCampos,
            icon: const Icon(Icons.clear_all),
            tooltip: 'Limpiar todo',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Campo para ingresar el peso
            TextField(
              controller: _pesoController,
              keyboardType: TextInputType.number, // Teclado numérico
              decoration: const InputDecoration(
                labelText: 'Peso (kg)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.monitor_weight),
                hintText: 'Ej: 70.5',
              ),
            ),
            const SizedBox(height: 20), // Espaciador
            // Campo para ingresar la altura
            TextField(
              controller: _alturaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Altura (m)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.height),
                hintText: 'Ej: 1.75',
              ),
            ),
            const SizedBox(height: 20),

            // Botón para calcular
            ElevatedButton(
              onPressed: _calcularIMC,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: const Text('Calcular IMC'),
            ),
            const SizedBox(height: 30),

            // Muestra los resultados solo si se ha calculado un IMC
            if (_imc > 0) ...[
              Card(
                color: _getColorCategoria().withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'Resultado:',
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _imc.toStringAsFixed(2), // Muestra 2 decimales
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _categoria,
                        style: TextStyle(
                          fontSize: 20,
                          color: _getColorCategoria(),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Tabla de referencia de IMC
                      _buildTablaReferencia(),
                    ],
                  ),
                ),
              ),
            ] else ...[
              // Muestra información educativa cuando no hay resultados
              _buildInfoIMC(),
            ],
          ],
        ),
      ),
    );
  }

  /// Devuelve un color diferente según la categoría del IMC
  Color _getColorCategoria() {
    switch (_categoria) {
      case 'Bajo peso':
        return Colors.orange;
      case 'Peso normal':
        return Colors.green;
      case 'Sobrepeso':
        return Colors.yellow;
      case 'Obesidad Grado I':
        return Colors.orange;
      case 'Obesidad Grado II':
        return Colors.red;
      case 'Obesidad Grado III':
        return Colors.red[900]!;
      default:
        return Colors.grey;
    }
  }

  /// Construye la tabla de referencia de IMC
  Widget _buildTablaReferencia() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          const Text(
            'Referencia IMC:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          _buildFilaReferencia('Bajo peso', '< 18.5', Colors.orange),
          _buildFilaReferencia('Normal', '18.5 - 24.9', Colors.green),
          _buildFilaReferencia('Sobrepeso', '25 - 29.9', Colors.yellow),
          _buildFilaReferencia('Obesidad I', '30 - 34.9', Colors.orange),
          _buildFilaReferencia('Obesidad II', '35 - 39.9', Colors.red),
          _buildFilaReferencia('Obesidad III', '≥ 40', Colors.red[900]!),
        ],
      ),
    );
  }

  /// Construye una fila de la tabla de referencia
  Widget _buildFilaReferencia(String categoria, String rango, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(categoria)),
          Text(rango, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  /// Construye el panel de información educativa
  Widget _buildInfoIMC() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¿Qué es el IMC?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'El Índice de Masa Corporal (IMC) es una medida que relaciona '
              'tu peso con tu altura. Es una herramienta útil para evaluar '
              'si tu peso está dentro de un rango saludable.',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 10),
            Text(
              'Fórmula: IMC = peso (kg) / altura (m)²',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
