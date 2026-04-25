import 'package:flutter/material.dart';

void main() {
  runApp(const RetroProgrammerCalc());
}

/// Widget raíz de la aplicación
/// Configura MaterialApp con tema oscuro y la pantalla principal
class RetroProgrammerCalc extends StatelessWidget {
  const RetroProgrammerCalc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(), // Tema oscuro para aspecto profesional
      home: const CalculatorScreen(),
    );
  }
}

/// Pantalla principal de la calculadora
/// StatefulWidget porque necesita actualizar el estado al presionar botones
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

/// Estado de la pantalla de la calculadora
/// Maneja la lógica de las operaciones matemáticas y operaciones binarias
class _CalculatorScreenState extends State<CalculatorScreen> {
  // Variables de estado
  String display = '0'; // Número actual mostrado en pantalla
  String subDisplay = ''; // Operación anterior (ej: "5 +")
  double? firstOperand; // Primer número de la operación
  String? operator; // Operador seleccionado (+, -, ×, ÷, AND, OR, XOR, NOT)
  bool shouldReset = false; // Indica si el próximo dígito debe reemplazar el display

  /// Maneja el evento cuando se presiona un botón
  /// [label] - El texto del botón presionado
  void _onPressed(String label) {
    setState(() {
      // Si es un número (0-9)
      if (RegExp(r'[0-9]').hasMatch(label)) {
        if (display == '0' || shouldReset) {
          display = label; // Reemplaza el 0 inicial o el número anterior
          shouldReset = false;
        } else {
          display += label; // Concatena el dígito
        }
      }
      // Botón Limpiar Todo (AC)
      else if (label == 'AC') {
        display = '0';
        subDisplay = '';
        firstOperand = null;
        operator = null;
      }
      // Botón Eliminar (DEL)
      else if (label == 'DEL') {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1); // Elimina el último carácter
        } else {
          display = '0';
        }
      }
      // Operadores matemáticos (+, -, ×, ÷)
      else if (['+', '-', '×', '÷'].contains(label)) {
        firstOperand = double.tryParse(display); // Convierte el display a número
        operator = label;
        subDisplay = '$display $label'; // Muestra la operación en el subDisplay
        shouldReset = true; // El próximo dígito reemplazará el display
      }
      // OPERADORES BINARIOS: AND, OR, XOR, NOT
      else if (label == 'AND') {
        // AND: Da 1 solo si ambos bits son 1
        // Ejemplo: 5 AND 3 = 1 (101 AND 011 = 001)
        firstOperand = double.tryParse(display);
        operator = 'AND';
        subDisplay = '$display AND';
        shouldReset = true;
      }
      else if (label == 'OR') {
        // OR: Da 1 si al menos uno de los bits es 1
        // Ejemplo: 5 OR 3 = 7 (101 OR 011 = 111)
        firstOperand = double.tryParse(display);
        operator = 'OR';
        subDisplay = '$display OR';
        shouldReset = true;
      }
      else if (label == 'XOR') {
        // XOR: Da 1 solo si los bits son diferentes
        // Ejemplo: 5 XOR 3 = 6 (101 XOR 011 = 110)
        firstOperand = double.tryParse(display);
        operator = 'XOR';
        subDisplay = '$display XOR';
        shouldReset = true;
      }
      else if (label == 'NOT') {
        // NOT: Invierte todos los bits (unario, solo necesita un número)
        // Ejemplo: NOT 5 = -6 (invierte todos los bits en complemento a dos)
        double value = double.tryParse(display) ?? 0;
        int intValue = value.toInt();
        
        // Realiza la operación NOT (inversión de bits)
        // En Dart: ~intValue invierte todos los bits
        int result = ~intValue;
        
        display = result.toString();
        subDisplay = '';
        shouldReset = true;
      }
      // Botón Igual (=)
      else if (label == '=') {
        if (firstOperand != null && operator != null) {
          double secondOperand = double.tryParse(display) ?? 0;
          double result = 0;
          
          // Realiza la operación matemática según el operador
          if (operator == '+') result = firstOperand! + secondOperand;
          if (operator == '-') result = firstOperand! - secondOperand;
          if (operator == '×') result = firstOperand! * secondOperand;
          if (operator == '÷') result = secondOperand != 0 ? firstOperand! / secondOperand : 0;
          
          // Operaciones binarias (se convierten a enteros primero)
          if (operator == 'AND') {
            // AND: Operación binaria AND entre dos números enteros
            int a = firstOperand!.toInt();
            int b = secondOperand.toInt();
            result = (a & b).toDouble(); // & es el operador AND en Dart
          }
          if (operator == 'OR') {
            // OR: Operación binaria OR entre dos números enteros
            int a = firstOperand!.toInt();
            int b = secondOperand.toInt();
            result = (a | b).toDouble(); // | es el operador OR en Dart
          }
          if (operator == 'XOR') {
            // XOR: Operación binaria XOR entre dos números enteros
            int a = firstOperand!.toInt();
            int b = secondOperand.toInt();
            result = (a ^ b).toDouble(); // ^ es el operador XOR en Dart
          }
          
          // Formatea el resultado
          subDisplay = '';
          display = result.toString().endsWith('.0') 
              ? result.toInt().toString() // Elimina .0 si es entero
              : result.toStringAsFixed(2); // Limita a 2 decimales
          
          // Reinicia el estado para la próxima operación
          firstOperand = null;
          operator = null;
          shouldReset = true;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B2D31), // Fondo gris oscuro profesional
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // ENCABEZADO: Logo y título
              Row(
                children: const [
                  Icon(Icons.code, color: Colors.white38, size: 18), // Ícono de código
                  SizedBox(width: 8),
                  Text("PROGRAMMER CALC", 
                    style: TextStyle(
                      color: Colors.white38,
                      letterSpacing: 1.5, // Espaciado de letras para aspecto retro
                      fontWeight: FontWeight.bold,
                      fontSize: 12
                    )),
                ],
              ),
              const SizedBox(height: 15),
              
              // PANTALLA: Display principal
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1C1F), // Negro con tinte azul
                  borderRadius: BorderRadius.circular(24), // Bordes redondeados suave
                  border: Border.all(color: Colors.white10, width: 1.5), // Borde sutil
                  boxShadow: [
                    // Sombra para profundidad
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 5)
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end, // Alinea a la derecha
                  children: [
                    // SubDisplay: muestra la operación anterior
                    Text(
                      subDisplay,
                      style: const TextStyle(
                        color: Colors.white24, // Gris oscuro para subtexto
                        fontSize: 18,
                        fontFamily: 'monospace' // Fuente monoespaciada (estilo programador)
                      )
                    ),
                    Text(
                      display, 
                      style: const TextStyle(
                        color: Colors.white, // Blanco para el número principal
                        fontSize: 64, // Tamaño grande y legible
                        fontWeight: FontWeight.w300, // Peso ligero para elegancia
                        fontFamily: 'monospace' // Fuente monoespaciada
                      )
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // TECLADO: Grid de botones
              Expanded(
                child: Column(
                  children: [
                    // Fila 1: AC, DEL, AND, OR, XOR, NOT
                    Row(
                      children: [
                        _buildButton("AC", isMetal: true, flex: 2, textColor: const Color(0xFF4A7A7C)),
                        _buildButton("DEL", isMetal: true, flex: 2, textColor: const Color(0xFF4A7A7C)),
                        _buildButton("AND", isMetal: true, fontSize: 10), // Operador binario AND
                        _buildButton("OR", isMetal: true, fontSize: 10), // Operador binario OR
                        _buildButton("XOR", isMetal: true, fontSize: 10), // Operador binario XOR
                        _buildButton("NOT", isMetal: true, fontSize: 10), // Operador binario NOT (unario)
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Fila 2: 7, 8, 9, ÷
                    _buildRow(["7", "8", "9", "÷"]),
                    // Fila 3: 4, 5, 6, ×
                    _buildRow(["4", "5", "6", "×"]),
                    // Fila 4: 1, 2, 3, -
                    _buildRow(["1", "2", "3", "-"]),
                    // Fila 5: 0, ., +
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          _buildButton("0", flex: 3), // 0 ocupa 3 espacios
                          _buildButton(".", flex: 1),
                          _buildButton("+", flex: 1),
                        ],
                      ),
                    ),
                    // Fila 6: = (ocupa todo el ancho)
                    Row(
                      children: [
                        _buildButton("=", flex: 4),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Constructor de filas de botones
  /// Simplifica la creación de filas con 4 botones
  Widget _buildRow(List<String> labels) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: labels.map((l) => _buildButton(l)).toList(),
      ),
    );
  }

  /// Constructor de botones individuales
  /// Crea botones con efecto 3D retro usando gradientes y sombras
  /// 
  /// Parámetros:
  /// - [label]: Texto del botón
  /// - [isMetal]: Si es true, usa colores metálicos (para AC, DEL, AND, OR, XOR, NOT)
  /// - [flex]: Ancho relativo del botón en la fila
  /// - [textColor]: Color del texto (sobreescribe el color por defecto)
  /// - [fontSize]: Tamaño de la fuente
  Widget _buildButton(String label, {
    bool isMetal = false,
    int flex = 1,
    Color? textColor,
    double fontSize = 22
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          onTap: () => _onPressed(label),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12), // Bordes redondeados
              // GRADIENTE: Crea el efecto 3D (luz arriba-izquierda)
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isMetal 
                  // Botones de control (AC, DEL) y binarios (AND, OR, XOR, NOT) - colores metálicos teal
                  ? [const Color(0xFFD1D5D8), const Color(0xFF8E999D)]
                  // Botones normales - colores beige crema
                  : [const Color(0xFFF1F0E8), const Color(0xFFD6D3C4)],
              ),
              // SOMBRAS: Crean profundidad y efecto tátil
              boxShadow: [
                // Sombra inferior oscura
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  offset: const Offset(0, 4),
                  blurRadius: 2
                ),
                // Sombra superior clara (destaca el borde superior)
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.5),
                  offset: const Offset(-1, -1),
                  blurRadius: 2
                ),
              ],
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  // Colores:
                  // - Metálicos: teal oscuro
                  // - Normales: gris oscuro (para contraste en fondo claro)
                  color: textColor ?? (isMetal ? const Color(0xFF6B7A7C) : const Color(0xFF333333)),
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}