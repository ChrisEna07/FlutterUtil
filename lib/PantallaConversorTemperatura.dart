// Importamos los paquetes necesarios de Flutter
import 'package:flutter/material.dart';

// =============================================================================
// PANTALLA CONVERSOR DE TEMPERATURA
// =============================================================================

/// Pantalla para convertir entre Celsius, Fahrenheit y Kelvin
/// Fórmulas de conversión:
/// - Celsius a Fahrenheit: (°C × 9/5) + 32
/// - Celsius a Kelvin: °C + 273.15
/// - Fahrenheit a Celsius: (°F - 32) × 5/9
/// - Fahrenheit a Kelvin: (°F - 32) × 5/9 + 273.15
/// - Kelvin a Celsius: K - 273.15
/// - Kelvin a Fahrenheit: (K - 273.15) × 9/5 + 32
class PantallaConversorTemperatura extends StatefulWidget {
  const PantallaConversorTemperatura({super.key});

  @override
  _PantallaConversorTemperaturaState createState() =>
      _PantallaConversorTemperaturaState();
}

class _PantallaConversorTemperaturaState
    extends State<PantallaConversorTemperatura> {
  // Controladores para cada campo de temperatura
  final TextEditingController _celsiusController = TextEditingController();
  final TextEditingController _fahrenheitController = TextEditingController();
  final TextEditingController _kelvinController = TextEditingController();

  // Variable para controlar qué campo está siendo editado
  String _campoEditando = '';

  /// Convierte desde Celsius a Fahrenheit y Kelvin
  void _convertirDesdeCelsius(String value) {
    if (value.isEmpty) {
      _limpiarCampos();
      return;
    }

    // Si no estamos editando Celsius, salimos para evitar bucles
    if (_campoEditando != 'celsius') return;

    final double? celsius = double.tryParse(value);
    if (celsius == null) return;

    setState(() {
      // Fórmulas de conversión
      _fahrenheitController.text = ((celsius * 9 / 5) + 32).toStringAsFixed(2);
      _kelvinController.text = (celsius + 273.15).toStringAsFixed(2);
    });
  }

  /// Convierte desde Fahrenheit a Celsius y Kelvin
  void _convertirDesdeFahrenheit(String value) {
    if (value.isEmpty) {
      _limpiarCampos();
      return;
    }

    if (_campoEditando != 'fahrenheit') return;

    final double? fahrenheit = double.tryParse(value);
    if (fahrenheit == null) return;

    setState(() {
      _celsiusController.text = ((fahrenheit - 32) * 5 / 9).toStringAsFixed(2);
      _kelvinController.text = (((fahrenheit - 32) * 5 / 9) + 273.15)
          .toStringAsFixed(2);
    });
  }

  /// Convierte desde Kelvin a Celsius y Fahrenheit
  void _convertirDesdeKelvin(String value) {
    if (value.isEmpty) {
      _limpiarCampos();
      return;
    }

    if (_campoEditando != 'kelvin') return;

    final double? kelvin = double.tryParse(value);
    if (kelvin == null) return;

    setState(() {
      _celsiusController.text = (kelvin - 273.15).toStringAsFixed(2);
      _fahrenheitController.text = (((kelvin - 273.15) * 9 / 5) + 32)
          .toStringAsFixed(2);
    });
  }

  /// Limpia todos los campos de texto
  void _limpiarCampos() {
    setState(() {
      _celsiusController.clear();
      _fahrenheitController.clear();
      _kelvinController.clear();
      _campoEditando = '';
    });
  }

  /// Muestra información sobre las escalas de temperatura
  void _mostrarInfoTemperatura() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Escalas de Temperatura'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInfoEscala(
                'Celsius (°C)',
                'Sistema métrico. Punto de congelación: 0°C, ebullición: 100°C',
              ),
              _buildInfoEscala(
                'Fahrenheit (°F)',
                'Sistema imperial. Punto de congelación: 32°F, ebullición: 212°F',
              ),
              _buildInfoEscala(
                'Kelvin (K)',
                'Escala absoluta. Cero absoluto: 0K (-273.15°C)',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  /// Construye la información de cada escala
  Widget _buildInfoEscala(String titulo, String descripcion) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(descripcion, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de Temperatura'),
        backgroundColor: Colors.orange,
        actions: [
          // Botón para información
          IconButton(
            onPressed: _mostrarInfoTemperatura,
            icon: const Icon(Icons.info_outline),
            tooltip: 'Información',
          ),
          // Botón para limpiar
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
            // Campo Celsius
            _buildTextField(
              'Celsius (°C)',
              _celsiusController,
              _convertirDesdeCelsius,
              'celsius',
              Icons.ac_unit, // Icono de nieve para frío
            ),
            const SizedBox(height: 20),

            // Campo Fahrenheit
            _buildTextField(
              'Fahrenheit (°F)',
              _fahrenheitController,
              _convertirDesdeFahrenheit,
              'fahrenheit',
              Icons.thermostat, // Icono de termómetro
            ),
            const SizedBox(height: 20),

            // Campo Kelvin
            _buildTextField(
              'Kelvin (K)',
              _kelvinController,
              _convertirDesdeKelvin,
              'kelvin',
              Icons.science, // Icono de ciencia
            ),
            const SizedBox(height: 30),

            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _limpiarCampos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('Limpiar Todo'),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _mostrarInfoTemperatura,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 20,
                    ),
                  ),
                  child: const Text('Info'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Panel de información y ejemplos
            _buildPanelEjemplos(),
          ],
        ),
      ),
    );
  }

  /// Widget reusable para campos de texto con botón de limpiar
  Widget _buildTextField(
    String label,
    TextEditingController controller,
    Function(String) onChanged,
    String tipo,
    IconData icono,
  ) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(icono),
        suffixIcon: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            controller.clear();
            _limpiarCampos();
          },
        ),
      ),
      onTap: () {
        // Establece qué campo estamos editando
        setState(() {
          _campoEditando = tipo;
        });
      },
      onChanged: onChanged,
    );
  }

  /// Construye el panel de ejemplos de temperaturas comunes
  Widget _buildPanelEjemplos() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'Temperaturas de Referencia:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildFilaEjemplo('Cero absoluto', '-273.15°C', '-459.67°F', '0K'),
            _buildFilaEjemplo('Congelación agua', '0°C', '32°F', '273.15K'),
            _buildFilaEjemplo(
              'Temperatura ambiente',
              '20°C',
              '68°F',
              '293.15K',
            ),
            _buildFilaEjemplo(
              'Temperatura corporal',
              '37°C',
              '98.6°F',
              '310.15K',
            ),
            _buildFilaEjemplo('Ebullición agua', '100°C', '212°F', '373.15K'),
            _buildFilaEjemplo('Horno moderado', '180°C', '356°F', '453.15K'),
            _buildFilaEjemplo(
              'Superficie solar',
              '5500°C',
              '9932°F',
              '5773.15K',
            ),
          ],
        ),
      ),
    );
  }

  /// Construye una fila de ejemplo de temperatura
  Widget _buildFilaEjemplo(
    String descripcion,
    String celsius,
    String fahrenheit,
    String kelvin,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                descripcion,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Text(
                celsius,
                style: const TextStyle(fontSize: 10, color: Colors.blue),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Text(
                fahrenheit,
                style: const TextStyle(fontSize: 10, color: Colors.orange),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Text(
                kelvin,
                style: const TextStyle(fontSize: 10, color: Colors.purple),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
