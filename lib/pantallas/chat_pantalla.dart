import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../proveedores/chat_proveedor.dart';
import '../proveedores/tema_proveedor.dart';
import '../widgets/burbuja_mensaje.dart';

class ChatPantalla extends StatefulWidget {
  const ChatPantalla({super.key});

  @override
  State<ChatPantalla> createState() => _ChatPantallaState();
}

class _ChatPantallaState extends State<ChatPantalla> {
  final _controlador = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chatProv = Provider.of<ChatProveedor>(context);
    final temaProv = Provider.of<TemaProveedor>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          '💬 Chat Local',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 4,
        actions: [
          IconButton(
            tooltip: 'Editar perfil',
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/perfil/editar'),
          ),
          IconButton(
            tooltip: 'Cambiar tema',
            icon: const Icon(Icons.brightness_6),
            onPressed: temaProv.alternarTema,
          ),
        ],
      ),

      // CUERPO DEL CHAT
      body: Column(
        children: [
          // Lista de mensajes
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                image: temaProv.temaActual.brightness == Brightness.dark
                    ? const DecorationImage(
                        image: AssetImage('assets/bg_dark.png'),
                        fit: BoxFit.cover,
                      )
                    : const DecorationImage(
                        image: AssetImage('assets/bg_light.png'),
                        fit: BoxFit.cover,
                      ),
              ),
              child: ListView.builder(
                reverse: true,
                itemCount: chatProv.mensajes.length,
                itemBuilder: (ctx, i) {
                  final mensaje = chatProv.mensajes[chatProv.mensajes.length - 1 - i];
                  return BurbujaMensaje(
                    mensaje: mensaje,
                    index: chatProv.mensajes.length - 1 - i,
                  );
                },
              ),
            ),
          ),

          // Zona de entrada de texto
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.9),
            child: Row(
              children: [
                // BOTÓN DE ARCHIVO
                IconButton(
                  tooltip: 'Adjuntar archivo o imagen',
                  icon: const Icon(Icons.attach_file),
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: () async {
                    final picker = ImagePicker();
                    final file = await picker.pickImage(source: ImageSource.gallery);
                    if (file != null) {
                      chatProv.enviarMensaje(
                        '[Imagen adjunta]',
                        fileUrl: file.path,
                        fileName: file.name,
                      );
                    }
                  },
                ),

                // CAMPO DE TEXTO
                Expanded(
                  child: TextField(
                    controller: _controlador,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: 'Escribe un mensaje...',
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surfaceVariant,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 6),

                // BOTÓN ENVIAR
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: IconButton(
                    tooltip: 'Enviar mensaje',
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (_controlador.text.trim().isNotEmpty) {
                        chatProv.enviarMensaje(_controlador.text.trim());
                        _controlador.clear();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}