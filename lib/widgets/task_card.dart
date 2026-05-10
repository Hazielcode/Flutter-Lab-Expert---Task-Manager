import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final Map<String, dynamic> tarea;

  const TaskCard({super.key, required this.tarea});

  @override
  Widget build(BuildContext context) {
    // Evaluamos el color de la prioridad de forma programática.
    // ¿Por qué? Aislar la lógica de presentación fuera de la estructura declarativa 
    // del Widget mantiene el "Tree" limpio, facilitando la legibilidad y preparándolo 
    // para ser testeable unitariamente.
    Color badgeColor;
    switch (tarea['prioridad']) {
      case 'Alta':
        badgeColor = Colors.redAccent;
        break;
      case 'Media':
        badgeColor = Colors.orangeAccent;
        break;
      default:
        badgeColor = Colors.green;
    }

    // Se instancia Card sin parámetros de diseño visual.
    // ¿Por qué? El diseño (BorderRadius, elevation) se abstrae hacia el CardTheme global 
    // en main.dart. Si requerimos un rediseño de UI, modificamos un solo archivo maestro.
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16.0),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          child: Icon(
            Icons.task_alt,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(
          tarea['titulo'],
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('Estado: ${tarea['estado']}'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: badgeColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: badgeColor),
          ),
          child: Text(
            tarea['prioridad'],
            style: TextStyle(
              color: badgeColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        onTap: () {
          // Placeholder arquitectónico para futura navegación a detalles
        },
      ),
    );
  }
}
