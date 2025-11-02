import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget{
  final TextEditingController controlador;
  final String etiqueta;
  final bool esContrasena;
  final TextInputType tipoTeclado;
  final IconData? icono;

  const CustomTextField({
    super.key,
    required this.controlador,
    required this.etiqueta,
    this.esContrasena = false,
    this.tipoTeclado = TextInputType.text,
    this.icono,
  });

  @override
  State<CustomTextField> createState()=> _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField>{

  bool _ocultar= true;

  @override
  Widget build(BuildContext context){

    return TextField(
      controller: widget.controlador,
      obscureText: widget.esContrasena ? _ocultar : false,
      keyboardType: widget.tipoTeclado,
      decoration: InputDecoration(
        labelText: widget.etiqueta,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: widget.icono!= null ? Icon(widget.icono) : null,
        suffixIcon: widget.esContrasena
            ? IconButton(
          icon: Icon(_ocultar ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _ocultar= !_ocultar),
        )
            : null,
      ),
    );
  }
}
