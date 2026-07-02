import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InterruptorPage(), 
    );
  }
}

class InterruptorPage extends StatefulWidget {
  const InterruptorPage({super.key});

  @override
  State<InterruptorPage> createState() => _InterruptorPageState();
}

class _InterruptorPageState extends State<InterruptorPage> {
  // 1. Definimos la variable de estado (un booleano)
  bool estaEncendido = false;

  // 2. Función para alternar el estado
  void alternarLuz() {
    setState(() {
      estaEncendido = !estaEncendido; // Cambia de true a false, o de false a true
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El color de fondo cambia dinámicamente según el estado
      backgroundColor: estaEncendido ? Colors.yellow[100] : Colors.grey[900],
      appBar: AppBar(
        title: const Text('Interruptor setState'),
        centerTitle: true,
        backgroundColor: estaEncendido ? Colors.yellow[700] : Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // El icono cambia según el estado
            Icon(
              estaEncendido ? Icons.lightbulb : Icons.lightbulb_outline,
              size: 150,
              color: estaEncendido ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 20),
            // El texto cambia según el estado
            Text(
              estaEncendido ? '¡LA LUZ ESTÁ ENCENDIDA!' : 'Todo está oscuro...',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: estaEncendido ? Colors.black87 : Colors.white,
              ),
            ),
          ],
        ),
      ),
      // El botón flotante ejecuta la acción
      floatingActionButton: FloatingActionButton(
        onPressed: alternarLuz,
        backgroundColor: estaEncendido ? Colors.amber : Colors.blueGrey,
        child: Icon(
          estaEncendido ? Icons.power_settings_new : Icons.power_off,
          color: Colors.white,
        ),
      ),
    );
  }
}