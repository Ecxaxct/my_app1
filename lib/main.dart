import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'proveedores/chat_proveedor.dart';
import 'proveedores/perfil_proveedor.dart';
import 'proveedores/tema_proveedor.dart';
import 'pantallas/chat_pantalla.dart';
import 'pantallas/editar_perfil_pantalla.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProveedor()),
        ChangeNotifierProvider(create: (_) => PerfilProveedor()),
        ChangeNotifierProvider(create: (_) => TemaProveedor()),
      ],
      child: Consumer<TemaProveedor>(
        builder: (context, tema, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Chat Local',
            theme: tema.temaActual,
            initialRoute: '/',
            routes: {
              '/': (ctx) => const ChatPantalla(),
              '/perfil/editar': (ctx) => const EditarPerfilPantalla(),
            },
          );
        },
      ),
    );
  }
}