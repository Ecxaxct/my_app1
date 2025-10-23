import 'dart:convert';
import 'package:http/http.dart' as http;
import '../modelos/mensaje.dart';

class ApiServicio {
  static const String urlBase = "https://mockapi.example.com/chat";

  // Simula obtener mensajes desde API
  static Future<List<Mensaje>> obtenerMensajes() async {
    try {
      final res = await http.get(Uri.parse(urlBase));
      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => Mensaje(
          texto: e['text'],
          fecha: DateTime.parse(e['timestamp']),
          esMio: e['isMe'] ?? false,
        )).toList();
      }
    } catch (e) {
      // Error -> retornar lista vacía
    }
    return [];
  }

  // Simula enviar mensaje a la API
  static Future<void> enviarMensaje(Mensaje msg) async {
    try {
      await http.post(
        Uri.parse(urlBase),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'text': msg.texto,
          'timestamp': msg.fecha.toIso8601String(),
          'isMe': msg.esMio,
        }),
      );
    } catch (e) {
      // Error -> ignorar
    }
  }
}