import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acerca del Agente'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/icono.png'), // TODO: imagen dinámica
            ),
            const SizedBox(height: 16),
            const Text('Nombre: Yonell Romero', style: TextStyle(fontSize: 18)),
            const Text('Matrícula: 2022-0478', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text(
              '“Servir a la patria es un deber, proteger su frontera un honor.”',
              style: TextStyle(fontStyle: FontStyle.italic, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
