import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/mensaje.dart';

class ChatProveedor with ChangeNotifier {
  List<Mensaje> _mensajes = [];

  List<Mensaje> get mensajes => _mensajes;

  ChatProveedor() {
    _cargarMensajes();
  }

  Future<void> _cargarMensajes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('mensajes');
    if (data != null) {
      List<dynamic> decoded = jsonDecode(data);
      _mensajes = decoded.map((e) => Mensaje(
        texto: e['texto'],
        fecha: DateTime.parse(e['fecha']),
        esMio: e['esMio'],
        fileUrl: e['fileUrl'],
        fileName: e['fileName'],
        fileMime: e['fileMime'],
      )).toList();
      notifyListeners();
    }
  }

  Future<void> _guardarMensajes() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('mensajes', jsonEncode(_mensajes.map((m) => {
      'texto': m.texto,
      'fecha': m.fecha.toIso8601String(),
      'esMio': m.esMio,
      'fileUrl': m.fileUrl,
      'fileName': m.fileName,
      'fileMime': m.fileMime,
    }).toList()));
  }

  void enviarMensaje(String texto, {String? fileUrl, String? fileName, String? fileMime}) {
    final nuevo = Mensaje(
      texto: texto,
      fecha: DateTime.now(),
      esMio: true,
      fileUrl: fileUrl,
      fileName: fileName,
      fileMime: fileMime,
    );
    _mensajes.add(nuevo);
    _guardarMensajes();
    notifyListeners();
  }

  void eliminarMensaje(int index) {
    _mensajes.removeAt(index);
    _guardarMensajes();
    notifyListeners();
  }

  void editarMensaje(int index, String nuevoTexto) {
    final msg = _mensajes[index];
    _mensajes[index] = Mensaje(
      texto: nuevoTexto,
      fecha: msg.fecha,
      esMio: msg.esMio,
      fileUrl: msg.fileUrl,
      fileName: msg.fileName,
      fileMime: msg.fileMime,
    );
    _guardarMensajes();
    notifyListeners();
  }
}