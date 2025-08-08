import 'package:flutter/material.dart';
import '../models/person.dart';
import 'dart:io';

class PersonCard extends StatelessWidget {
  final Person person;
  final VoidCallback? onTap;

  const PersonCard({
    super.key,
    required this.person,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundImage: person.photoPath != null
    ? FileImage(File(person.photoPath!))
    : null,
child: person.photoPath == null ? const Icon(Icons.person) : null,
        ),
        title: Text(person.name ?? 'Desconocido'),
        subtitle: Text(
          '${person.dateTime.toLocal()}'.split('.')[0],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
