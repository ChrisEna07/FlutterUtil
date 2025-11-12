// Importamos los paquetes necesarios de Flutter
import 'package:flutter/material.dart';

// =============================================================================
// PANTALLA CONVERSOR FIBONACCI
// =============================================================================

/// Pantalla para generar secuencias de Fibonacci
/// Fibonacci: cada número es la suma de los dos anteriores (0, 1, 1, 2, 3, 5, 8...)
/// Fórmula: F(n) = F(n-1) + F(n-2) con F(0) = 0, F(1) = 1
class PantallaConversorFibonacci extends StatefulWidget {
  const PantallaConversorFibonacci({super.key});

  @override
  _PantallaConversorFibonacciState createState() =>
      _PantallaConversorFibonacciState();
}

class _PantallaConversorFibonacciState
    extends State<PantallaConversorFibonacci> {
  final TextEditingController _numeroController = TextEditingController();
  List<int> _secuencia = []; // Lista para almacenar la secuencia
  String _mensaje = ''; // Mensaje de estado
  bool _calculando = false; // Para mostrar indicador de carga

  /// Genera la secuencia de Fibonacci
  void _generarSecuencia() async {
    final int? n = int.tryParse(_numeroController.text);

    // Validación de entrada
    if (n == null || n < 1) {
      setState(() {
        _mensaje = 'Por favor ingresa un número válido mayor a 0';
        _secuencia.clear();
      });
      return;
    }

    if (n > 100) {
      setState(() {
        _mensaje = 'Por favor ingresa un número menor o igual a 100';
        _secuencia.clear();
      });
      return;
    }

    setState(() {
      _calculando = true;
      _mensaje = 'Calculando...';
    });

    // Simulamos un pequeño delay para mostrar el indicador de carga
    await Future.delayed(const Duration(milliseconds: 100));

    setState(() {
      _secuencia = _calcularFibonacci(n);
      _mensaje = 'Secuencia Fibonacci de $n términos:';
      _calculando = false;
    });
  }

  /// Calcula la secuencia de Fibonacci de forma iterativa (más eficiente que recursivo)
  List<int> _calcularFibonacci(int n) {
    // Casos base
    if (n == 1) return [0];
    if (n == 2) return [0, 1];

    // Algoritmo iterativo (más eficiente que recursivo para números grandes)
    List<int> fib = [0, 1]; // Inicia con los dos primeros números

    for (int i = 2; i < n; i++) {
      // Cada nuevo número es la suma de los dos anteriores
      fib.add(fib[i - 1] + fib[i - 2]);
    }

    return fib;
  }

  /// Limpia todos los campos
  void _limpiarCampos() {
    setState(() {
      _numeroController.clear();
      _secuencia.clear();
      _mensaje = '';
      _calculando = false;
    });
  }

  /// Muestra información sobre la secuencia de Fibonacci
  void _mostrarInfoFibonacci() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Secuencia de Fibonacci'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'La secuencia de Fibonacci es una serie numérica donde cada número '
                'es la suma de los dos anteriores:',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 10),
              const Text(
                '0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144...',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Propiedades interesantes:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              _buildInfoItem('• Relación con la proporción áurea (φ ≈ 1.618)'),
              _buildInfoItem('• Aparece en la naturaleza (conchas, flores)'),
              _buildInfoItem('• Usada en algoritmos y matemáticas'),
              _buildInfoItem('• Crecimiento exponencial'),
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

  /// Construye un item de información
  Widget _buildInfoItem(String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(texto, style: const TextStyle(fontSize: 12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor Fibonacci'),
        backgroundColor: Colors.purple,
        actions: [
          // Botón para información
          IconButton(
            onPressed: _mostrarInfoFibonacci,
            icon: const Icon(Icons.info_outline),
            tooltip: 'Información Fibonacci',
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
            // Campo de entrada para el número de términos
            TextField(
              controller: _numeroController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número de términos',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
                hintText: 'Ej: 10',
                helperText: 'Máximo 100 términos',
              ),
            ),
            const SizedBox(height: 20),

            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calculando ? null : _generarSecuencia,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: _calculando
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : const Text('Generar Secuencia'),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _limpiarCampos,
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
            const SizedBox(height: 30),

            // Muestra resultados o información
            if (_calculando) ...[
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 20),
                      Text('Calculando secuencia...'),
                    ],
                  ),
                ),
              ),
            ] else if (_mensaje.isNotEmpty) ...[
              // Encabezado de resultados
              Text(
                _mensaje,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              // Lista de la secuencia
              Expanded(child: _buildListaSecuencia()),
            ] else ...[
              // Información inicial
              Expanded(child: _buildInfoInicial()),
            ],
          ],
        ),
      ),
    );
  }

  /// Construye la lista de la secuencia Fibonacci
  Widget _buildListaSecuencia() {
    return Card(
      child: Column(
        children: [
          // Encabezado de la lista
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.purple[50],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    '#',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[800],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Término',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[800],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Valor',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[800],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          // Lista de términos
          Expanded(
            child: ListView.builder(
              itemCount: _secuencia.length,
              itemBuilder: (context, index) {
                return _buildItemSecuencia(index, _secuencia[index]);
              },
            ),
          ),

          // Resumen al final
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total de términos: ${_secuencia.length}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Último valor: ${_secuencia.isNotEmpty ? _secuencia.last : 0}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Construye un item de la secuencia
  Widget _buildItemSecuencia(int index, int valor) {
    Color colorFondo = index % 2 == 0 ? Colors.white : Colors.grey[50]!;

    return Container(
      color: colorFondo,
      child: ListTile(
        leading: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(
              (index + 1).toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        title: Text(
          'F(${index})', // Notación matemática F(n)
          style: const TextStyle(fontFamily: 'monospace'),
          textAlign: TextAlign.center,
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.purple[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            valor.toString(),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
    );
  }

  /// Construye el panel de información inicial
  Widget _buildInfoInicial() {
    return const SingleChildScrollView(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Generador de Secuencia Fibonacci',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              Text(
                'La secuencia de Fibonacci es una serie numérica famosa donde '
                'cada número es la suma de los dos anteriores:',
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 10),
              Text(
                'F(0) = 0\n'
                'F(1) = 1\n'
                'F(n) = F(n-1) + F(n-2)',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              Text(
                'Ejemplo para 10 términos:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text(
                '0, 1, 1, 2, 3, 5, 8, 13, 21, 34',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'monospace',
                  color: Colors.purple,
                ),
              ),
              SizedBox(height: 15),
              Text(
                '¿Cómo usar?',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text('1. Ingresa el número de términos deseado'),
              Text('2. Haz clic en "Generar Secuencia"'),
              Text('3. Explora la secuencia generada'),
            ],
          ),
        ),
      ),
    );
  }
}
