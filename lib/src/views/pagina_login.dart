import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class PaginaLogin extends StatefulWidget{
  const PaginaLogin({super.key});

  @override
  State<PaginaLogin> createState() => _PaginaLoginEstado();
}

class _PaginaLoginEstado extends State<PaginaLogin>{

  final TextEditingController correoControlador= TextEditingController();
  final TextEditingController contrasenaControlador= TextEditingController();
  bool ocultarContra= true;

  void iniciarSesion(){

    final correo= correoControlador.text.trim();
    final contrasena= contrasenaControlador.text.trim();

    if (correo.isEmpty || contrasena.isEmpty){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor complete todos los campos')),
      );
      return;
    }

    if (!correo.endsWith('@unah.hn')){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El correo debe ser institucional (@unah.hn)')),
      );
      return;
    }

    if (contrasena.length < 6){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('La contrasena debe tener al menos 6 caracteres')),
      );
      return;
    }
    Navigator.pushNamed(context, '/todos');
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  'assets/images/unah_logo.png',
                  height: 160,
                ),
                const SizedBox(height: 25),

                const Text(
                  'Iniciar sesion',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D47A1),
                  ),
                ),

                const SizedBox(height: 40),
                CustomTextField(
                  etiqueta: 'Correo institucional',
                  controlador: correoControlador,
                  icono: Icons.email,
                ),

                const SizedBox(height: 20),
                CustomTextField(
                  etiqueta: 'Contrasena (numero de cuenta)',
                  controlador: contrasenaControlador,
                  esContrasena: true,
                  icono: Icons.lock,
                ),

                const SizedBox(height: 30),
                BotonPersonalizado(
                  texto: 'Ingresar',
                  alPresionar: iniciarSesion,
                  colorFondo: Colors.yellow,
                  colorTexto: const Color(0xFF0D47A1),
                ),

                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/register');
                  },
                  child: const Text(
                    '¿No tienes cuenta? Registrate',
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
      ),
    );
  }
}
