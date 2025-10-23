import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../proveedores/perfil_proveedor.dart';

class EditarPerfilPantalla extends StatefulWidget {
  const EditarPerfilPantalla({super.key});

  @override
  State<EditarPerfilPantalla> createState() => _EditarPerfilPantallaState();
}

class _EditarPerfilPantallaState extends State<EditarPerfilPantalla> {
  final _nombreCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();

  @override
  void didChangeDependencies() {
    final perfil = Provider.of<PerfilProveedor>(context, listen: false);
    _nombreCtrl.text = perfil.nombre;
    _correoCtrl.text = perfil.correo;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final perfilProv = Provider.of<PerfilProveedor>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Editar Perfil')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: perfilProv.seleccionarImagen,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: perfilProv.imagenPerfil,
              ),
            ),
            const SizedBox(height: 20),
            TextField(controller: _nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(controller: _correoCtrl, decoration: const InputDecoration(labelText: 'Correo')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                perfilProv.guardarPerfil(_nombreCtrl.text, _correoCtrl.text, perfilProv.imagenPath);
                Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}