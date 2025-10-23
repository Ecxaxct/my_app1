import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PerfilProveedor with ChangeNotifier {
  String nombre = 'Usuario';
  String correo = 'correo@ejemplo.com';
  String? imagenPath;

  PerfilProveedor() {
    _cargarPerfil();
  }

  Future<void> _cargarPerfil() async {
    final prefs = await SharedPreferences.getInstance();
    nombre = prefs.getString('nombre') ?? 'Usuario';
    correo = prefs.getString('correo') ?? 'correo@ejemplo.com';
    imagenPath = prefs.getString('imagenPath');
    notifyListeners();
  }

  Future<void> guardarPerfil(String nuevoNombre, String nuevoCorreo, String? nuevaImagen) async {
    nombre = nuevoNombre;
    correo = nuevoCorreo;
    imagenPath = nuevaImagen;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('nombre', nombre);
    prefs.setString('correo', correo);
    if (imagenPath != null) prefs.setString('imagenPath', imagenPath!);
    notifyListeners();
  }

  Future<void> seleccionarImagen() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      imagenPath = picked.path;
      notifyListeners();
    }
  }

  ImageProvider get imagenPerfil {
    if (imagenPath != null && File(imagenPath!).existsSync()) {
      return FileImage(File(imagenPath!));
    } else {
      return const AssetImage('assets/default_profile.png');
    }
  }
}