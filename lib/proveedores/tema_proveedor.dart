import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TemaProveedor with ChangeNotifier {
  bool _modoOscuro = false;

  TemaProveedor() {
    _cargarTema();
  }

  ThemeData get temaActual => _modoOscuro ? ThemeData.dark() : ThemeData.light();

  void alternarTema() {
    _modoOscuro = !_modoOscuro;
    _guardarTema();
    notifyListeners();
  }

  Future<void> _cargarTema() async {
    final prefs = await SharedPreferences.getInstance();
    _modoOscuro = prefs.getBool('modoOscuro') ?? false;
    notifyListeners();
  }

  Future<void> _guardarTema() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('modoOscuro', _modoOscuro);
  }
}