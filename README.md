# taskflow

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.



## Alcance de TaskFlow

Problema: necesito organizar actividades académicas y saber cuáles faltan.
Usuario objetivo: estudiante que planifica entregas semanales.

### Historias de usuario y criterios de aceptación
1. Como estudiante, quiero listar mis tareas para ver qué debo hacer.
   Criterio: la lista muestra título, prioridad y estado de cada tarea.
2. Como estudiante, quiero abrir una tarea para leer su descripción.
   Criterio: al tocar una tarjeta aparece el detalle de la tarea elegida.
3. Como estudiante, quiero crear una tarea para registrar un pendiente.
   Criterio: el formulario guarda una tarea válida y la lista la muestra.
4. Como estudiante, quiero editar una tarea para corregir sus datos.
   Criterio: los cambios guardados aparecen en lista y detalle.
5. Como estudiante, quiero eliminar una tarea terminada para limpiar la lista.
   Criterio: después de confirmar, la tarea desaparece de la lista.

### Modelo de datos
Task: id (entero único), title (texto), description (texto),
priority (Alta, Media o Baja), isCompleted (verdadero/falso),
userId (entero que identifica al usuario de prueba).

### Pantallas previstas
Lista: tarjetas de tareas y acción para crear.
Detalle: información completa y futuras acciones de editar o eliminar.
Formulario: campos de título, descripción y prioridad.

### Requisitos no funcionales
La navegación debe tener textos comprensibles.
Un id inexistente debe mostrar un mensaje en vez de cerrar la app.

### Contrato de API que necesitaremos
GET /tasks        listar tareas
GET /tasks/:id    consultar detalle
POST /tasks       crear tarea
PATCH /tasks/:id  actualizar tarea
DELETE /tasks/:id eliminar tarea



## API de tareas

**URL exacta:** `https://jsonplaceholder.typicode.com/todos`
**Parámetro `userId`:** Se consulta filtrando por `userId` (valor configurado en `TaskApiService`: `2`).
**Campos que llegan de la API:** `userId`, `id`, `title` y `completed` (este último se asigna a `isCompleted` en `Task.fromJson`).
**Valores por defecto en TaskFlow:** Como la API no devuelve descripción ni prioridad, `Task.fromJson` asigna `'Sin descripción (API)'` a `description` y `'Sin prioridad (API)'` a `priority`.
**Cambio de estado local:** Marcar o desmarcar una tarea como completada actualiza únicamente el estado en memoria de la aplicación durante la sesión actual; no se guarda en la API remota y se restablece al recargar o reiniciar la app.


## Estados de carga y error

- **Carga:** Se muestra un `CircularProgressIndicator` mientras `TasksViewModel.loadTasks()` consulta el repositorio de forma asíncrona (`isLoading = true`).
- **Éxito:** Con conexión a internet y `userId = 2` en `TaskApiService`, se muestran las tareas obtenidas de la API y al tocar una tarjeta se navega a su detalle (`/task/:id`). También se puede refrescar con el botón de la barra o deslizando hacia abajo (`RefreshIndicator`).
- **Vacío:** Se provocó cambiando temporalmente `userId` a `9999` en `TaskApiService` y reiniciando la app; al recibir una lista vacía sin error (`isEmpty`), se muestra el mensaje de lista sin tareas y el botón **Actualizar** (luego se restauró `userId = 2`).
- **Error y reintento:** Se provocó desactivando la conexión a internet y pulsando **Actualizar** o deslizando para refrescar; al fallar la petición, se muestra el mensaje de error y el botón **Reintentar**. Al volver a activar el internet y pulsar **Reintentar** (`context.read<TasksViewModel>().loadTasks()`), la lista se recupera sin reiniciar la aplicación.


## Persistencia local de preferencias (Sesión 13)

- El nombre mostrado del usuario se almacena localmente en el dispositivo mediante `SharedPreferencesAsync` (paquete `shared_preferences`) utilizando la clave `user_name` (con valor inicial `'Estudiante'` cuando aún no existe un valor guardado).
- **Nota de seguridad:** esta funcionalidad corresponde únicamente a una **preferencia local no sensible** para personalizar la interfaz; **no representa una sesión autenticada ni almacena credenciales o tokens de acceso**.


## Búsqueda, filtrado y accesibilidad (Sesión 14)

- `TasksViewModel` expone `query`, `onlyPending`, `visibleTasks`, `setQuery`, `setOnlyPending` y `clearFilters` calculando la lista filtrada desde la lista original sin mutar los datos del repositorio.
- `TaskSearchControls` encapsula el campo de búsqueda, el interruptor **Solo pendientes** y la acción **Limpiar filtros** conservando el foco y el estado del controlador de texto.