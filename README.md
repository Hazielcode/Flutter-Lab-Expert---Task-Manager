# 🚀 Task Manager Lab - Arquitectura Senior Flutter

## 🏗️ Arquitectura y Decisiones de Diseño

Este proyecto fue estructurado bajo las mejores prácticas de **Clean UI** y **Componentización**, aislando responsabilidades en diferentes carpetas (`screens`, `widgets`, `data`).

### 1. Sistema de Rutas Nombradas (`Named Routes`)
Implementado a nivel superior en el `MaterialApp`.
**¿Por qué?**
* **Desacoplamiento:** Las pantallas no necesitan importar los archivos de otras pantallas para poder navegar hacia ellas.
* **Escalabilidad y Seguridad:** Permite implementar un manejador central `onGenerateRoute` en el futuro para control de accesos (Guards de rutas protegidas) o el manejo de Deep-links (Notificaciones Push).
* **Gestión de Stack (Memoria):** Utilizar `pushReplacementNamed` en transiciones clave (como del Login al Menú) evita acumular pantallas redundantes en la pila nativa del SO. Esto previene fugas de memoria y bloquea una brecha de UX crítica (evita que el usuario presione 'Atrás' en su celular y regrese al login estando ya autenticado).

### 2. ThemeData Global (Design System)
El `ThemeData` centraliza la paleta de colores, la familia tipográfica (Google Fonts) y los estilos estructurales de Tarjetas/Botones en el archivo raíz.
**¿Por qué?**
* **Single Source of Truth (Única fuente de verdad):** Elimina los "Magic Colors" o estilos hardcodeados dispersos. Si cambia el manual de identidad del cliente, se ajusta únicamente el `main.dart`, reduciendo el tiempo de refactorización de O(N) a O(1).
* **Consistencia Inquebrantable:** Evita inconsistencias visuales en el DOM de widgets generadas por diferentes desarrolladores trabajando en paralelo.

### 3. Optimización de Renderizado (ListView.builder)
Para renderizar la lista de tareas, empleamos `ListView.builder`.
**¿Por qué?**
* **Gestión de Memoria (Lazy Render):** Renderiza dinámicamente solo los elementos que están en el "viewport" (área visible de la pantalla) del usuario. Usar `SingleChildScrollView` + `Column` instanciaría todos los nodos de la lista al mismo tiempo, lo que causaría "Jank" (caída severa de FPS a menos de 60) o "OOM" (Out Of Memory) si la lista escala a cientos de registros.

### 4. Guía de Mapeo de Datos (Maps -> UI)
**Estructura Base (`List<Map<String, dynamic>>`):**
```dart
{
  'id': '1',
  'titulo': 'Refactorizar arquitectura',
  'prioridad': 'Alta',
  'estado': 'Pendiente'
}
```
**¿Por qué usar `Map`?**
* **Representación fiel a JSON/NoSQL:** Los Mapas en Dart son la contraparte directa a una carga útil (Payload) JSON. Desarrollar contra estructuras basadas en Mapas permite validar la interfaz de usuario de forma "Backend-Agnostic". Cuando se conecte a un microservicio real (Node.js/Express) o a Firebase, el parseo hacia la UI se mantendrá intacto, facilitando en el futuro la migración a DTOs strictos usando `freezed` o `json_serializable`.

**Flujo del Mapeo:**
1. **Iteración en memoria:** `ListView.builder` evalúa el `itemCount` de la base de datos simulada.
2. **Propagación descendente:** En cada iteración, extrae el Mapa específico (`mockDatabase[index]`) y lo inyecta hacia abajo (Top-Down) en el Widget sin estado `TaskCard`.
3. **Inyección Semántica:** Dentro de `TaskCard`, se extraen las llaves (ej. `['titulo']`) y se acomodan limpiamente en los slots nativos del `ListTile` (`leading`, `title`, `trailing`).
