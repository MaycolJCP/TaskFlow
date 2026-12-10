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


# TaskFlow

Aplicación móvil desarrollada en Flutter para gestionar tareas personales (listado, detalle, creación, edición, eliminación, búsqueda/filtrado y preferencias locales), pensada para estudiantes y usuarios que necesitan organizar sus pendientes de forma rápida y clara con retroalimentación ante errores de red.

## Requisitos

- **Flutter SDK** y **Dart SDK** instalados y configurados en el `PATH`.
- **Android SDK** y herramientas de compilación de Android.
- Un **emulador Android** o un **teléfono Android físico** con depuración USB/inalámbrica habilitada.

## Instalación

Clona el repositorio y entra en la carpeta del proyecto:
   ```bash
   git clone https://github.com/MaycolJCP/TaskFlow.git
   cd taskflow


## Requisitos
Flutter SDK, Android SDK y un emulador o teléfono.

## Instalación
flutter pub get
flutter run


## Arquitectura
TaskFlow sigue una arquitectura en capas (MVVM + repositorio y servicio HTTP) para separar la interfaz de usuario, el estado, la lógica de negocio y el acceso a datos:

Plaintext
View (Screens / Widgets)
  └── TasksViewModel (ChangeNotifier: estado de carga, CRUD y filtros derivados)
        └── TaskRepository (contrato y coordinación de datos)
              └── TaskApiService (cliente HTTP con Dio)
                    └── API REST externa



##Estructura de archivos principales

lib/main.dart: punto de entrada de la aplicación y configuración de ChangeNotifierProvider.

lib/taskflow_app.dart: configuración de MaterialApp.router y navegación con go_router (/, /new, /task/:id, /settings).

lib/core/:

app_theme.dart: tema visual de la aplicación.

task_failure.dart: manejo tipado de errores de red y operación.

user_preferences.dart: lectura y guardado de preferencias locales con SharedPreferencesAsync (clave user_name, valor por defecto 'Estudiante').

settings_screen.dart: pantalla de Configuración (/settings) para editar y guardar el nombre mostrado.

lib/features/tasks/:

domain/: modelo Task y contrato del repositorio.

data/: TaskApiService (dio) e implementación de TaskRepository.

presentation/:

tasks_view_model.dart: gestión de estado (tasks, visibleTasks, query, onlyPending, loadTasks, createTask, updateTask, deleteTask, toggleCompleted, clearFilters).

task_list_screen.dart: pantalla principal con listado, controles de búsqueda/filtro, recarga y acceso a configuración.

task_search_controls.dart: campo de búsqueda por título, interruptor Solo pendientes y botón Limpiar filtros.

task_detail_screen.dart: detalle, cambio de estado completado/pendiente, edición y eliminación de tarea.

task_form_screen.dart: formulario con validación para crear o editar tareas.

test/: pruebas unitarias y de widgets (task_model_test.dart, tasks_view_model_test.dart, task_widgets_test.dart, fake_task_repository.dart).

## Funcionalidades y persistencia

Gestión de tareas (CRUD): consulta del listado, vista de detalle, creación, edición, marcado de completado y eliminación con mensajes de éxito o error y opción Reintentar ante fallos de carga.

Búsqueda y filtrado local (Sesión 14): búsqueda por título sin distinguir mayúsculas/minúsculas, filtro Solo pendientes, combinación de ambos criterios, mensaje No hay resultados para estos filtros. y botón Limpiar filtros para recuperar la lista completa cargada sin mutar los datos originales ni reconsultar la API.

Accesibilidad: tooltip en botones con ícono, semanticLabel en indicadores de estado de tarea y soporte de escalado de texto.

Preferencias locales (Sesión 13): guarda el nombre del usuario localmente en el dispositivo mediante SharedPreferencesAsync (clave user_name). Nota de seguridad: corresponde únicamente a una preferencia local de interfaz; no representa una sesión autenticada ni almacena credenciales o tokens.

## API y limitaciones
Servicio: TaskApiService utiliza dio para consumir la API REST de tareas (https://jsonplaceholder.typicode.com, endpoint /todos), mapeando los campos JSON (id, title, completed) al modelo Task.

Limitaciones conocidas:

Al utilizar un servicio público de pruebas como JSONPlaceholder, las operaciones de escritura (POST, PUT/PATCH, DELETE) devuelven respuestas simuladas exitosas pero no guardan cambios de forma permanente en el servidor remoto; al recargar desde la API se recupera el conjunto original del servidor.

La preferencia de nombre (user_name) se almacena únicamente de forma local en el dispositivo y no se sincroniza con ningún backend.

## Pruebas

Ejecuta el formateo, el análisis estático y las pruebas automatizadas desde la raíz del proyecto:

Bash
dart format lib test
flutter analyze
flutter test


## Capturas

A continuación se describen las vistas principales verificadas en la aplicación:

Lista de tareas (/): muestra el listado de tareas obtenidas de la API, controles de búsqueda por título, filtro Solo pendientes, botón Limpiar filtros y botón Nueva tarea.

Detalle de tarea (/task/:id): muestra título, descripción, prioridad, estado de completado y acciones para editar o eliminar.

Formulario (/new): permite ingresar y validar título, descripción, prioridad y fecha límite antes de guardar.

Manejo de errores y filtros: muestra mensajes claros ante fallos de red con botón Reintentar, así como el estado No hay resultados para estos filtros. cuando una búsqueda no tiene coincidencias.

Configuración (/settings): permite guardar el nombre del usuario y conservarlo tras reiniciar la aplicación.


