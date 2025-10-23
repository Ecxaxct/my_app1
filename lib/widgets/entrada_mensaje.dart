import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../proveedores/chat_proveedor.dart';

class EntradaMensaje extends StatefulWidget {
  const EntradaMensaje({super.key});

  @override
  State<EntradaMensaje> createState() => _EntradaMensajeState();
}

class _EntradaMensajeState extends State<EntradaMensaje> {
  final _controller = TextEditingController();

  void _enviar() {
    final texto = _controller.text;
    if (texto.trim().isEmpty) return;
    Provider.of<ChatProveedor>(context, listen: false).enviarMensaje(texto);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Escribe un mensaje...",
                contentPadding: EdgeInsets.all(10),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: _enviar,
          )
        ],
      ),
    );
  }
}