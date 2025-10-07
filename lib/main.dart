import 'package:flutter/material.dart';

void main() {
  runApp(const OperacionesApp());
}

class OperacionesApp extends StatelessWidget {
  const OperacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Operaciones Matemáticas',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purpleAccent,
          brightness: Brightness.light,
        ),
      ),
      home: const OperacionesPage(),
    );
  }
}

class OperacionesPage extends StatefulWidget {
  const OperacionesPage({super.key});

  @override
  State<OperacionesPage> createState() => _OperacionesPageState();
}

class _OperacionesPageState extends State<OperacionesPage> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  double resultado = 0;
  String operacion = "";

  void calcular(String tipo) {
    final double n1 = double.tryParse(num1Controller.text) ?? 0;
    final double n2 = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      operacion = tipo;
      switch (tipo) {
        case 'Suma':
          resultado = n1 + n2;
          break;
        case 'Resta':
          resultado = n1 - n2;
          break;
        case 'Multiplicación':
          resultado = n1 * n2;
          break;
        case 'División':
          resultado = n2 != 0 ? n1 / n2 : double.nan;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo con degradado
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Card(
              color: Colors.white.withOpacity(0.9),
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Operaciones Matemáticas',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 30),
                      TextField(
                        controller: num1Controller,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Ingrese el primer número',
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.looks_one, color: Colors.purple),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: num2Controller,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Ingrese el segundo número',
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.looks_two, color: Colors.pink),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          _buildButton('Suma', Colors.tealAccent, Icons.add),
                          _buildButton('Resta', Colors.orangeAccent, Icons.remove),
                          _buildButton('Multiplicación', Colors.blueAccent, Icons.close),
                          _buildButton('División', Colors.redAccent, Icons.divide),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Text(
                        'Operación: $operacion',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Resultado: ${resultado.isNaN ? "Error (división entre 0)" : resultado.toString()}',
                        style: const TextStyle(
                          fontSize: 24,
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(String tipo, Color color, IconData icono) {
    return ElevatedButton.icon(
      onPressed: () => calcular(tipo),
      icon: Icon(icono, color: Colors.white),
      label: Text(tipo, style: const TextStyle(color: Colors.white, fontSize: 16)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
        shadowColor: color.withOpacity(0.6),
      ),
    );
  }
}