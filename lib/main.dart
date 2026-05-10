import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/add_task_screen.dart';

void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos un ThemeData global (Design System) en la raíz de la app.
    // ¿Por qué? Definir temas a nivel de MaterialApp delega el estilo implícitamente por 
    // todo el subárbol de Widgets mediante InheritedWidgets. Esto evita repetir código 
    // (Principio DRY) en cada pantalla, garantiza consistencia visual y permite a la app 
    // escalar fácilmente para soportar múltiples temas (ej. Dark Mode / White Labeling).
    return MaterialApp(
      title: 'Task Manager Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6200EA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6200EA),
          primary: const Color(0xFF6200EA),
          secondary: const Color(0xFF03DAC6),
        ),
        // Aplicamos Google Fonts inyectándolo directamente al textTheme por defecto.
        // ¿Por qué? Todo widget de tipo Text() o input heredará 'Poppins' automáticamente.
        // Esto reduce drásticamente el código basura ("Boilerplate") asociado a TextStyles.
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
        cardTheme: CardTheme(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 2,
            backgroundColor: const Color(0xFF6200EA),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
            textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
      
      // Implementamos un sistema de Rutas Nombradas (Named Routes).
      // ¿Por qué? Las rutas en formato String actúan como un contrato centralizado. 
      // Un botón en la app no necesita saber "cómo" construir la vista destino, 
      // solo necesita solicitar el nombre de la ruta. Esto favorece la inyección de 
      // dependencias en pantallas complejas y simplifica el mapeo de "Deep Links".
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/menu': (context) => const MenuScreen(),
        '/tasks': (context) => const TasksScreen(),
        '/add-task': (context) => const AddTaskScreen(),
      },
    );
  }
}
