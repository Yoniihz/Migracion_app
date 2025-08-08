import 'dart:io';
import 'package:flutter/material.dart';
import '../models/person.dart';
import 'package:audioplayers/audioplayers.dart';

class DetailsScreen extends StatelessWidget {
  final Person person;
  const DetailsScreen({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    final AudioPlayer audioPlayer = AudioPlayer();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles del Registro'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            if (person.photoPath != null)
              Image.file(
                File(person.photoPath!),
                height: 200,
                fit: BoxFit.cover,
              ),
            const SizedBox(height: 16),
            Text("Nombre: ${person.name ?? 'Desconocido'}"),
            Text("Edad estimada: ${person.estimatedAge?.toString() ?? 'N/D'}"),
            Text("Nacionalidad: ${person.nationality ?? 'N/D'}"),
            Text("Fecha y hora: ${person.dateTime}"),
            Text("Ubicación: ${person.location ?? 'No capturada'}"),
            const SizedBox(height: 16),
            Text("Descripción:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(person.description),
            const SizedBox(height: 16),
            if (person.audioPath != null)
              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text("Reproducir nota de voz"),
                onPressed: () async {
                  await audioPlayer.play(DeviceFileSource(person.audioPath!));
                },
              ),
          ],
        ),
      ),
    );
  }
}
