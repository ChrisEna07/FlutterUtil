// Importamos los paquetes necesarios de Flutter
import 'package:flutter/material.dart';
import 'dart:math'; // Para generar números aleatorios

// =============================================================================
// PANTALLA GENERADOR Y VALIDADOR DE PASSWORD
// =============================================================================

/// Pantalla para generar contraseñas seguras con validación de fortaleza
/// o ingresar manualmente un password para analizarlo
class PantallaGeneradorPassword extends StatefulWidget {
  const PantallaGeneradorPassword({super.key});

  @override
  _PantallaGeneradorPasswordState createState() =>
      _PantallaGeneradorPasswordState();
}

class _PantallaGeneradorPasswordState extends State<PantallaGeneradorPassword> {
  final TextEditingController _longitudController = TextEditingController(
    text: '12',
  );
  final TextEditingController _passwordManualController =
      TextEditingController();

  String _password = '';
  bool _incluirMayusculas = true;
  bool _incluirMinusculas = true;
  bool _incluirNumeros = true;
  bool _incluirSimbolos = true;
  String _fortalezaPassword = ''; // Para mostrar la fortaleza del password
  Color _colorFortaleza = Colors.grey; // Color según la fortaleza

  // Variable para controlar el modo (generar o manual)
  bool _modoGenerador = true; // true = generar, false = manual

  /// Cambia entre el modo generador y modo manual
  void _cambiarModo(bool esGenerador) {
    setState(() {
      _modoGenerador = esGenerador;
      if (esGenerador) {
        // Si cambia a modo generador, limpia el campo manual
        _passwordManualController.clear();
      } else {
        // Si cambia a modo manual, analiza el password actual si existe
        if (_password.isNotEmpty) {
          _passwordManualController.text = _password;
          _validarFortalezaPassword(); // Re-valida la fortaleza
        }
      }
    });
  }

  /// Genera un password aleatorio según las preferencias del usuario
  void _generarPassword() {
    final int longitud = int.tryParse(_longitudController.text) ?? 12;

    // Validaciones de entrada
    if (longitud < 4) {
      _mostrarSnackBar('La longitud mínima es 4');
      return;
    }

    if (longitud > 50) {
      _mostrarSnackBar('La longitud máxima es 50');
      return;
    }

    if (!_incluirMayusculas &&
        !_incluirMinusculas &&
        !_incluirNumeros &&
        !_incluirSimbolos) {
      _mostrarSnackBar('Selecciona al menos un tipo de carácter');
      return;
    }

    setState(() {
      _password = _crearPassword(longitud);
      _validarFortalezaPassword(); // Valida la fortaleza del password generado
    });
  }

  /// Analiza un password ingresado manualmente
  void _analizarPasswordManual() {
    final String password = _passwordManualController.text.trim();

    if (password.isEmpty) {
      _mostrarSnackBar('Ingresa un password para analizar');
      return;
    }

    setState(() {
      _password = password;
      _validarFortalezaPassword(); // Valida la fortaleza del password manual
    });
  }

  /// Crea un password aleatorio con los caracteres permitidos
  String _crearPassword(int longitud) {
    // Definimos los conjuntos de caracteres disponibles
    const String mayusculas = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const String minusculas = 'abcdefghijklmnopqrstuvwxyz';
    const String numeros = '0123456789';
    const String simbolos = '!@#\$%^&*()_+-=[]{}|;:,.<>?';

    // Construimos el string de caracteres permitidos según las selecciones
    String caracteresPermitidos = '';
    if (_incluirMayusculas) caracteresPermitidos += mayusculas;
    if (_incluirMinusculas) caracteresPermitidos += minusculas;
    if (_incluirNumeros) caracteresPermitidos += numeros;
    if (_incluirSimbolos) caracteresPermitidos += simbolos;

    final Random random = Random();

    // Generamos el password seleccionando caracteres aleatorios
    return String.fromCharCodes(
      Iterable.generate(
        longitud,
        (_) => caracteresPermitidos.codeUnitAt(
          random.nextInt(caracteresPermitidos.length),
        ),
      ),
    );
  }

  /// Valida la fortaleza del password usando expresiones regulares (regex)
  void _validarFortalezaPassword() {
    String passwordAValidar = _modoGenerador
        ? _password
        : _passwordManualController.text;

    if (passwordAValidar.isEmpty) {
      _fortalezaPassword = '';
      _colorFortaleza = Colors.grey;
      return;
    }

    int criterios = 0;

    // Regex para validar diferentes criterios de fortaleza

    // Al menos una mayúscula
    if (RegExp(r'[A-Z]').hasMatch(passwordAValidar)) criterios++;

    // Al menos una minúscula
    if (RegExp(r'[a-z]').hasMatch(passwordAValidar)) criterios++;

    // Al menos un número
    if (RegExp(r'[0-9]').hasMatch(passwordAValidar)) criterios++;

    // Al menos un símbolo
    if (RegExp(r'[!@#$%^&*()_+\-=\[\]{}|;:,.<>?]').hasMatch(passwordAValidar))
      criterios++;

    // Longitud mínima de 8 caracteres
    if (passwordAValidar.length >= 8) criterios++;

    // Longitud mínima de 12 caracteres
    if (passwordAValidar.length >= 12) criterios++;

    // Longitud mínima de 16 caracteres (criterio extra)
    if (passwordAValidar.length >= 16) criterios++;

    // Determinamos la fortaleza basada en los criterios cumplidos
    if (criterios >= 7) {
      _fortalezaPassword = 'Muy Fuerte 💪';
      _colorFortaleza = Colors.green;
    } else if (criterios >= 6) {
      _fortalezaPassword = 'Fuerte 👍';
      _colorFortaleza = Colors.lightGreen;
    } else if (criterios >= 5) {
      _fortalezaPassword = 'Moderada 👌';
      _colorFortaleza = Colors.orange;
    } else if (criterios >= 4) {
      _fortalezaPassword = 'Débil 👎';
      _colorFortaleza = Colors.red;
    } else {
      _fortalezaPassword = 'Muy Débil 💀';
      _colorFortaleza = Colors.red[900]!;
    }
  }

  /// Muestra un mensaje temporal en la parte inferior
  void _mostrarSnackBar(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), duration: const Duration(seconds: 2)),
    );
  }

  /// Simula la copia del password (en app real usarías el portapapeles)
  void _copiarPassword() {
    String passwordACopiar = _modoGenerador
        ? _password
        : _passwordManualController.text;

    if (passwordACopiar.isNotEmpty) {
      _mostrarSnackBar('Password copiado al portapapeles: $passwordACopiar');
      // En una app real:
      // Clipboard.setData(ClipboardData(text: passwordACopiar));
    } else {
      _mostrarSnackBar('No hay password para copiar');
    }
  }

  /// Limpia todos los campos
  void _limpiarCampos() {
    setState(() {
      _password = '';
      _passwordManualController.clear();
      _fortalezaPassword = '';
      _colorFortaleza = Colors.grey;
    });
  }

  /// Muestra información sobre seguridad de passwords
  void _mostrarInfoSeguridad() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Consejos de Seguridad'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildConsejo('🔒', 'Usa al menos 12 caracteres'),
              _buildConsejo(
                '🔑',
                'Combina mayúsculas, minúsculas, números y símbolos',
              ),
              _buildConsejo('🚫', 'No uses información personal'),
              _buildConsejo('🔄', 'Usa passwords diferentes para cada cuenta'),
              _buildConsejo('📱', 'Considera usar un gestor de passwords'),
              _buildConsejo('⏰', 'Cambia tus passwords regularmente'),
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

  /// Construye un consejo de seguridad
  Widget _buildConsejo(String emoji, String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(child: Text(texto, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generador y Validador de Password'),
        backgroundColor: Colors.red,
        actions: [
          // Botón para información de seguridad
          IconButton(
            onPressed: _mostrarInfoSeguridad,
            icon: const Icon(Icons.security),
            tooltip: 'Consejos de seguridad',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Selector de modo (Generador o Manual)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Selecciona el modo:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _cambiarModo(true),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _modoGenerador
                                  ? Colors.red
                                  : Colors.grey,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Generar Password'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _cambiarModo(false),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: !_modoGenerador
                                  ? Colors.red
                                  : Colors.grey,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Analizar Password'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // CONTENIDO DINÁMICO SEGÚN EL MODO SELECCIONADO
            if (_modoGenerador) ...[
              // MODO GENERADOR - Configuración del generador
              _buildPanelGenerador(),
            ] else ...[
              // MODO MANUAL - Campo para ingresar password
              _buildPanelManual(),
            ],

            const SizedBox(height: 20),

            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _modoGenerador
                        ? _generarPassword
                        : _analizarPasswordManual,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      _modoGenerador ? 'Generar Password' : 'Analizar Password',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: _limpiarCampos,
                  icon: const Icon(Icons.clear_all),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    padding: const EdgeInsets.all(15),
                  ),
                  tooltip: 'Limpiar todo',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // PANEL DE RESULTADOS - Se muestra si hay un password
            if ((_modoGenerador && _password.isNotEmpty) ||
                (!_modoGenerador &&
                    _passwordManualController.text.isNotEmpty)) ...[
              _buildPanelResultados(),
            ] else ...[
              // Información inicial cuando no hay resultados
              _buildInfoInicial(),
            ],
          ],
        ),
      ),
    );
  }

  /// Widget para el panel de configuración del generador
  Widget _buildPanelGenerador() {
    return Column(
      children: [
        // Campo para la longitud del password
        TextField(
          controller: _longitudController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Longitud del password',
            border: OutlineInputBorder(),
            helperText: 'Entre 4 y 50 caracteres',
            prefixIcon: Icon(Icons.numbers),
          ),
        ),
        const SizedBox(height: 20),

        // Opciones para tipos de caracteres
        _buildCheckbox('Incluir mayúsculas (A-Z)', _incluirMayusculas, (value) {
          setState(() => _incluirMayusculas = value!);
        }),
        _buildCheckbox('Incluir minúsculas (a-z)', _incluirMinusculas, (value) {
          setState(() => _incluirMinusculas = value!);
        }),
        _buildCheckbox('Incluir números (0-9)', _incluirNumeros, (value) {
          setState(() => _incluirNumeros = value!);
        }),
        _buildCheckbox('Incluir símbolos (!@#...)', _incluirSimbolos, (value) {
          setState(() => _incluirSimbolos = value!);
        }),
      ],
    );
  }

  /// Widget para el panel de ingreso manual
  Widget _buildPanelManual() {
    return Column(
      children: [
        Text(
          'Ingresa un password para analizar su fortaleza:',
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _passwordManualController,
          obscureText: true, // Oculta el texto para mayor seguridad
          decoration: const InputDecoration(
            labelText: 'Password a analizar',
            border: OutlineInputBorder(),
            helperText: 'El password no se almacena, solo se analiza',
            prefixIcon: Icon(Icons.security),
          ),
          onChanged: (value) {
            // Analiza automáticamente mientras se escribe
            if (value.length > 3) {
              _validarFortalezaPassword();
            }
          },
        ),
        const SizedBox(height: 10),
        Text(
          'Consejo: Un password seguro debe tener mayúsculas, minúsculas, números y símbolos',
          style: TextStyle(
            fontSize: 12,
            color: Colors.orange[700],
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Widget para el panel de resultados
  Widget _buildPanelResultados() {
    String passwordMostrar = _modoGenerador
        ? _password
        : _passwordManualController.text;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Password generado o analizado
            Text(
              'Password:',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            SelectableText(
              // Permite seleccionar el texto
              passwordMostrar,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: 15),

            // Indicador de fortaleza
            if (_fortalezaPassword.isNotEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Fortaleza: ',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  Text(
                    _fortalezaPassword,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: _colorFortaleza,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Barra de progreso visual de fortaleza
              LinearProgressIndicator(
                value: _calcularProgresoFortaleza(),
                backgroundColor: Colors.grey[300],
                color: _colorFortaleza,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 15),
            ],

            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _copiarPassword,
                    icon: const Icon(Icons.copy),
                    label: const Text('Copiar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _modoGenerador
                        ? _generarPassword
                        : _analizarPasswordManual,
                    icon: Icon(
                      _modoGenerador ? Icons.refresh : Icons.analytics,
                    ),
                    label: Text(_modoGenerador ? 'Regenerar' : 'Re-analizar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Calcula el progreso para la barra de fortaleza (0.0 a 1.0)
  double _calcularProgresoFortaleza() {
    switch (_fortalezaPassword) {
      case 'Muy Fuerte 💪':
        return 1.0;
      case 'Fuerte 👍':
        return 0.8;
      case 'Moderada 👌':
        return 0.6;
      case 'Débil 👎':
        return 0.4;
      case 'Muy Débil 💀':
        return 0.2;
      default:
        return 0.0;
    }
  }

  /// Widget para información inicial
  Widget _buildInfoInicial() {
    return Expanded(
      child: SingleChildScrollView(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _modoGenerador
                      ? 'Generador de Passwords Seguros'
                      : 'Analizador de Fortaleza de Passwords',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  _modoGenerador
                      ? 'Este generador crea passwords seguros utilizando combinaciones '
                            'aleatorias de caracteres. Puedes personalizar:'
                      : 'Esta herramienta analiza la fortaleza de tus passwords existentes '
                            'basándose en varios criterios de seguridad:',
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 10),
                if (_modoGenerador) ...[
                  _buildItemInfo('• Longitud del password'),
                  _buildItemInfo('• Inclusión de mayúsculas y minúsculas'),
                  _buildItemInfo('• Uso de números'),
                  _buildItemInfo('• Símbolos especiales'),
                ] else ...[
                  _buildItemInfo('• Longitud del password'),
                  _buildItemInfo('• Uso de diferentes tipos de caracteres'),
                  _buildItemInfo('• Complejidad general'),
                  _buildItemInfo('• Cumplimiento de estándares de seguridad'),
                ],
                const SizedBox(height: 15),
                Text(
                  _modoGenerador
                      ? '¡Selecciona tus preferencias y haz clic en "Generar Password"!'
                      : '¡Ingresa tu password arriba y haz clic en "Analizar Password"!',
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Widget auxiliar para items de información
  Widget _buildItemInfo(String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 16, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(child: Text(texto, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  /// Widget reusable para checkboxes
  Widget _buildCheckbox(String title, bool value, Function(bool?) onChanged) {
    return CheckboxListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
      controlAffinity:
          ListTileControlAffinity.leading, // Checkbox a la izquierda
      dense: true, // Más compacto
    );
  }
}
