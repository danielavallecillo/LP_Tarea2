import 'package:flutter/material.dart';

class PaginaInicio extends StatelessWidget{
  const PaginaInicio({super.key});

  @override
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        backgroundColor: const Color(0xFF0D47A1),
      ),
      body: const Center(
        child: Text(
          'Bienvenido',
          style: TextStyle(fontSize: 20, color: Colors.black87),
        ),
      ),
    );
  }
}
