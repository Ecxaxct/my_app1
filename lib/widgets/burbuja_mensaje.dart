import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../modelos/mensaje.dart';
import '../proveedores/chat_proveedor.dart';

class BurbujaMensaje extends StatelessWidget {
  final Mensaje mensaje;
  final int index;

  const BurbujaMensaje({super.key, required this.mensaje, required this.index});

  @override
  Widget build(BuildContext context) {
    final chatProv = Provider.of<ChatProveedor>(context, listen: false);
    return GestureDetector(
      onLongPress: () {
        showModalBottomSheet(
          context: context,
          builder: (ctx) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Editar'),
                onTap: () {
                  Navigator.pop(ctx);
                  _mostrarDialogoEditar(context, chatProv);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete),
                title: const Text('Eliminar'),
                onTap: () {
                  chatProv.eliminarMensaje(index);
                  Navigator.pop(ctx);
                },
              ),
            ],
          ),
        );
      },
      child: Align(
        alignment: mensaje.esMio ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: mensaje.esMio ? Colors.blue[300] : Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(mensaje.texto),
        ),
      ),
    );
  }

  void _mostrarDialogoEditar(BuildContext context, ChatProveedor chatProv) {
    final controlador = TextEditingController(text: mensaje.texto);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar mensaje'),
        content: TextField(controller: controlador),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              chatProv.editarMensaje(index, controlador.text);
              Navigator.pop(ctx);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}