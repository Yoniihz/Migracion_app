import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _confirmDeleteAll(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('¿Borrar todos los registros?'),
        content: const Text('Esta acción eliminará permanentemente todos los datos guardados en el dispositivo.'),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text('Borrar Todo', style: TextStyle(color: Colors.red)),
            onPressed: () {
              // TODO: implementar borrado total
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registros Migratorios'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
      body: const Center(
        child: Text('No hay registros aún.'), // TODO: lista de registros
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => Navigator.pushNamed(context, '/register'),
            child: const Icon(Icons.person_add),
            tooltip: 'Registrar nuevo caso',
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'delete',
            backgroundColor: Colors.red,
            onPressed: () => _confirmDeleteAll(context),
            child: const Icon(Icons.delete_forever),
            tooltip: 'Borrar todo',
          ),
        ],
      ),
    );
  }
}
