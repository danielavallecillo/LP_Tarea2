import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class PaginaRegistro extends StatefulWidget{
  const PaginaRegistro({super.key});

  @override
  State<PaginaRegistro> createState() => _PaginaRegistroState();
}


class _PaginaRegistroState extends State<PaginaRegistro>{

  final TextEditingController nombreControlador = TextEditingController();
  final TextEditingController correoControlador = TextEditingController();
  final TextEditingController telefonoControlador = TextEditingController();
  final TextEditingController contrasenaControlador = TextEditingController();

  void registrarUsuario(){

    final nombre = nombreControlador.text.trim();
    final correo = correoControlador.text.trim();
    final telefono = telefonoControlador.text.trim();
    final contrasena = contrasenaControlador.text.trim();

    if (nombre.isEmpty || correo.isEmpty || telefono.isEmpty || contrasena.isEmpty){

      mostrarMensaje('Todos los campos son obligatorios');
      return;
    }

    if (!correo.endsWith('@unah.hn')){

      mostrarMensaje('El correo debe ser institucional');
      return;
    }

    if (contrasena.length < 6 ||
        !RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(contrasena)){

      mostrarMensaje('La contrasena debe tener al menos 6 caracteres y un simbolo especial');
      return;
    }
    mostrarMensaje('Registro exitoso');
    Navigator.pushReplacementNamed(context, '/login');
  }

  void mostrarMensaje(String mensaje){

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), backgroundColor: Colors.red.shade700),
    );
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro'),
        backgroundColor: const Color(0xFF0D47A1),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextField(controlador: nombreControlador, etiqueta: 'Nombre completo'),
              const SizedBox(height: 12),
              CustomTextField(
                controlador: correoControlador,
                etiqueta: 'Correo institucional',
                tipoTeclado: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controlador: telefonoControlador,
                etiqueta: 'Telefono',
                tipoTeclado: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controlador: contrasenaControlador,
                etiqueta: 'Contrasena',
                esContrasena: true,
              ),
              const SizedBox(height: 20),
              BotonPersonalizado(texto: 'Registrarse', alPresionar: registrarUsuario),
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                child: const Text(
                  'Ya tienes cuenta? Inicia sesion',
                  style: TextStyle(
                    color: Color(0xFF0D47A1),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
