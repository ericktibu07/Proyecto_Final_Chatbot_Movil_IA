import 'dart:math';
import 'package:flutter/material.dart';
import '../data/preguntas.dart';
import 'chat_screen.dart';
import 'resultados_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _indiceActual = 0;
  int? _opcionSeleccionada;
  bool _respondido = false;
  int _correctas = 0;
  List<Map<String, dynamic>> _respuestasIncorrectas = [];

  late List<Map<String, dynamic>> _preguntasSeleccionadas;

  @override
  void initState() {
    super.initState();
    _preguntasSeleccionadas = _obtenerPreguntasAleatorias(5);
  }

  List<Map<String, dynamic>> _obtenerPreguntasAleatorias(int cantidad) {
    final random = Random();
    final copia = List<Map<String, dynamic>>.from(preguntas);
    copia.shuffle(random);
    return copia.take(cantidad).toList();
  }

  void _validarRespuesta(int index) {
    if (_respondido) return;

    final int respuestaCorrecta = _preguntasSeleccionadas[_indiceActual]['respuestaCorrecta'] as int;
    final bool correcta = index == respuestaCorrecta;

    setState(() {
      _opcionSeleccionada = index;
      _respondido = true;
      if (correcta) {
        _correctas++;
      } else {
        _respuestasIncorrectas.add({
          'pregunta': _preguntasSeleccionadas[_indiceActual]['pregunta'],
          'respuestaUsuario': (_preguntasSeleccionadas[_indiceActual]['opciones'] as List<String>)[index],
          'respuestaCorrecta': (_preguntasSeleccionadas[_indiceActual]['opciones'] as List<String>)[respuestaCorrecta],
        });
      }
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(correcta ? '✅ ¡Correcto!' : '❌ Incorrecto'),
          content: Text(_preguntasSeleccionadas[_indiceActual]['explicacion'] as String),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _siguientePregunta();
              },
              child: const Text('Siguiente'),
            ),
          ],
        ),
      );
    });
  }

  void _siguientePregunta() {
    if (_indiceActual == _preguntasSeleccionadas.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultadosScreen(
            correctas: _correctas,
            total: _preguntasSeleccionadas.length,
            respuestasIncorrectas: _respuestasIncorrectas,
          ),
        ),
      );
    } else {
      setState(() {
        _indiceActual++;
        _opcionSeleccionada = null;
        _respondido = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final pregunta = _preguntasSeleccionadas[_indiceActual];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modo Examen'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Image.asset(pregunta['imagen'] as String, height: 160),
            const SizedBox(height: 20),
            Text(
              pregunta['pregunta'] as String,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ...(pregunta['opciones'] as List<String>).asMap().entries.map((entry) {
              final i = entry.key;
              final texto = entry.value;
              final seleccionado = i == _opcionSeleccionada;
              final correcto = i == (pregunta['respuestaCorrecta'] as int);

              Color colorFondo() {
                if (!_respondido) return Colors.white;
                if (seleccionado && correcto) return Colors.green[100]!;
                if (seleccionado && !correcto) return Colors.red[100]!;
                return Colors.white;
              }

              return Card(
                color: colorFondo(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
                child: ListTile(
                  title: Text(
                    texto,
                    style: const TextStyle(fontSize: 16),
                  ),
                  onTap: () => _validarRespuesta(i),
                ),
              );
            }).toList(),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChatScreen()),
                );
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('Habla con el Asistente'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                backgroundColor: Colors.indigoAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 5,
              ),
            )
          ],
        ),
      ),
    );
  }
}
