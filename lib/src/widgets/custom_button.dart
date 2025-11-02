import 'package:flutter/material.dart';

class BotonPersonalizado extends StatelessWidget{
  final String texto;
  final VoidCallback alPresionar;
  final Color colorFondo;
  final Color colorTexto;
  const BotonPersonalizado({
    super.key,
    required this.texto,
    required this.alPresionar,
    this.colorFondo = const Color(0xFFFFD600),
    this.colorTexto = const Color(0xFF0D47A1),
  });

  @override
  Widget build(BuildContext context){

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorFondo,
          foregroundColor: colorTexto,
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: alPresionar,
        child: Text(texto),
      ),
    );
  }
}
