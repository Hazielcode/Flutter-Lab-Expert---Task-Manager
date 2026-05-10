import 'package:flutter/material.dart';
import '../data/mock_database.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestor de Tareas'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      // Aplicación del patrón Lazy Loading mediante ListView.builder.
      // ¿Por qué? Es mandatorio en aplicaciones robustas usar .builder para colecciones 
      // de datos dinámicas. El framework Flutter recicla los contextos de los widgets a 
      // medida que el usuario hace "scroll", destruyendo los que salen de la pantalla y 
      // recreando los nuevos. Esto garantiza que el uso de RAM permanezca estable sin 
      // importar si la lista tiene 10 o 100,000 registros, asegurando siempre 60fps.
      body: ListView.builder(
        itemCount: taskDatabase.length,
        itemBuilder: (context, index) {
          final tarea = taskDatabase[index];
          return TaskCard(tarea: tarea);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add-task');
          setState(() {}); // Refrescar la pantalla al volver
        },
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
