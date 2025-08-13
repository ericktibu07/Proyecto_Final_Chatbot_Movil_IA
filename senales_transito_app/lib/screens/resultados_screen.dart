import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class ResultadosScreen extends StatelessWidget {
  final int correctas;
  final int total;
  final List<Map<String, dynamic>> respuestasIncorrectas;

  const ResultadosScreen({
    super.key,
    required this.correctas,
    required this.total,
    required this.respuestasIncorrectas,
  });

  @override
  Widget build(BuildContext context) {
    final incorrectas = total - correctas;

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              '✅ $correctas correctas / ❌ $incorrectas incorrectas de $total preguntas',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            if (respuestasIncorrectas.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: respuestasIncorrectas.length,
                  itemBuilder: (context, index) {
                    final error = respuestasIncorrectas[index];
                    return Card(
                      child: ListTile(
                        title: Text(error['pregunta']),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text('Tu respuesta: ${error['respuestaUsuario']}',
                                style: const TextStyle(color: Colors.red)),
                            Text('Correcta: ${error['respuestaCorrecta']}',
                                style: const TextStyle(color: Colors.green)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              )
            else
              const Text('¡Felicidades! Respondiste todo correctamente 🎉'),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const QuizScreen()),
                );
              },
              icon: const Icon(Icons.restart_alt),
              label: const Text('Volver a intentarlo'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            )
          ],
        ),
      ),
    );
  }
}
