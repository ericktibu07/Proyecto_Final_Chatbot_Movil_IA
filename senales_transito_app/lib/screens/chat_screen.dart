import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _mensajes = [];
  List<Map<String, dynamic>> _baseConocimiento = [];

  @override
  void initState() {
    super.initState();
    _cargarJson();
  }

  Future<void> _cargarJson() async {
    final String contenido = await rootBundle.loadString('assets/preguntas_frecuentes.json');
    final List<dynamic> jsonData = json.decode(contenido);
    setState(() {
      _baseConocimiento = List<Map<String, dynamic>>.from(jsonData);
    });
  }

  void _buscarYResponder(String preguntaUsuario) {
    if (_baseConocimiento.isEmpty) return;

    String respuesta = "Lo siento, no encontré una respuesta. Intenta reformular tu pregunta.";

    for (final item in _baseConocimiento) {
      final pregunta = item['pregunta']!.toLowerCase();
      if (preguntaUsuario.toLowerCase().contains(pregunta) ||
          pregunta.contains(preguntaUsuario.toLowerCase()) ||
          _esSimilar(preguntaUsuario.toLowerCase(), pregunta)) {
        respuesta = item['respuesta'];
        break;
      }
    }

    setState(() {
      _mensajes.add({"remitente": "bot", "mensaje": respuesta});
    });
  }

  bool _esSimilar(String a, String b) {
    final palabrasA = a.split(' ');
    final palabrasB = b.split(' ');
    int comunes = palabrasA.where((palabra) => palabrasB.contains(palabra)).length;
    return comunes >= 3;
  }

  void _enviarMensaje() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;

    setState(() {
      _mensajes.add({"remitente": "usuario", "mensaje": texto});
      _controller.clear();
    });

    Future.delayed(const Duration(milliseconds: 400), () {
      _buscarYResponder(texto);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Asistente de Tránsito")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              itemCount: _mensajes.length,
              itemBuilder: (context, index) {
                final msg = _mensajes[index];
                final esUsuario = msg["remitente"] == "usuario";

                return Align(
                  alignment: esUsuario ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(14),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      color: esUsuario ? Colors.lightBlueAccent[100] : Colors.grey[200],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(esUsuario ? 18 : 0),
                        bottomRight: Radius.circular(esUsuario ? 0 : 18),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      msg["mensaje"]!,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Escribe tu pregunta...",
                      filled: true,
                      fillColor: const Color(0xFFF0F3F7),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ClipOval(
                  child: Material(
                    color: Theme.of(context).primaryColor,
                    child: InkWell(
                      onTap: _enviarMensaje,
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
