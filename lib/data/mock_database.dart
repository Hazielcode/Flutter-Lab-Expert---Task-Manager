// En esta etapa de arquitectura, utilizamos una estructura List<Map<String, dynamic>> 
// en lugar de clases de modelo (POJOs/DTOs) estrictamente tipadas.
// ¿Por qué? Esta estructura emula a la perfección el formato de datos JSON no serializado 
// que recibimos típicamente de una API REST. Al inyectar Mapas a nuestros Widgets, 
// garantizamos que la capa de presentación (UI) sea agnóstica de la procedencia 
// de los datos, preparando el terreno para implementar un patrón de Repositorio en el futuro.

final List<Map<String, dynamic>> taskDatabase = [
  {
    'id': '1',
    'titulo': 'Diseñar arquitectura de rutas',
    'prioridad': 'Alta',
    'estado': 'Completado',
  },
  {
    'id': '2',
    'titulo': 'Configurar ThemeData y TextTheme',
    'prioridad': 'Media',
    'estado': 'Pendiente',
  },
  {
    'id': '3',
    'titulo': 'Implementar ListView.builder',
    'prioridad': 'Alta',
    'estado': 'En Progreso',
  },
  {
    'id': '4',
    'titulo': 'Actualizar dependencias de pubspec',
    'prioridad': 'Baja',
    'estado': 'Pendiente',
  },
  {
    'id': '5',
    'titulo': 'Testing de navegación del Stack',
    'prioridad': 'Alta',
    'estado': 'Pendiente',
  },
];
