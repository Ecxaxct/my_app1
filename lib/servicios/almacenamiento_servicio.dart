import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/mensaje.dart';

class AlmacenamientoServicio {
  static Future<void> guardarMensajes(List<Mensaje> mensajes) async {
    final prefs = await SharedPreferences.getInstance();
    final lista = mensajes.map((m) => jsonEncode({
      'texto': m.texto,
      'fecha': m.fecha.toIso8601String(),
      'esMio': m.esMio,
      'fileUrl': m.fileUrl,
      'fileName': m.fileName,
      'fileMime': m.fileMime,
    })).toList();
    prefs.setStringList('mensajes', lista);
  }

  static Future<List<Mensaje>> cargarMensajes() async {
  final prefs = await SharedPreferences.getInstance();
  final lista = prefs.getStringList('mensajes') ?? [];
  final mensajes = lista.map((e) {
    final data = jsonDecode(e);
    return Mensaje(
      texto: data['texto'],
      fecha: DateTime.parse(data['fecha']),
      esMio: data['esMio'],
      fileUrl: data['fileUrl'],
      fileName: data['fileName'],
      fileMime: data['fileMime'],
    );
  }).toList();
  return mensajes;
}

  static Future<void> guardarTema(bool esOscuro) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('modoOscuro', esOscuro);
  }

  static Future<bool> cargarTema() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('modoOscuro') ?? false;
  }

  static Future<void> guardarPerfil(Map perfil) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('perfil', jsonEncode(perfil));
  }

  static Future<Map?> cargarPerfil() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString('perfil');
    if (json == null) return null;
    return jsonDecode(json);
  }
}