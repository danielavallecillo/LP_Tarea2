import 'package:flutter/material.dart';
import 'src/views/pagina_login.dart';
import 'src/views/pagina_inicio.dart';
import 'src/views/pagina_registro.dart';

//Daniela Alejandra Vallecillo Flores 20212020968
//Nathaly Sujey Rodriguez Maldonado 20212020675

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      initialRoute: '/login',
      routes: {
        '/login': (context) => const PaginaLogin(),
        '/register': (context) => const PaginaRegistro(),
        '/todos': (context) => PaginaInicio(),
      },
    );
  }
}
