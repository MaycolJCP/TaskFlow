# Presentación escrita de TaskFlow

## 1. Proyecto
- Repositorio: https://github.com/MaycolJCP/TaskFlow.git
- APK: Compilado en `build/app/outputs/flutter-apk/app-release.apk` (adjunto en la entrega o generado mediante `flutter build apk --release`).
- Problema que resuelve: Centraliza la gestión de tareas diarias desde una aplicación móvil clara y ligera, ofreciendo retroalimentación visible ante fallos de red, búsqueda y filtrado local sin alterar los datos base, y personalización del nombre de usuario en el dispositivo.
- Usuario objetivo: Estudiantes y usuarios que desean organizar sus tareas pendientes de forma rápida y sencilla en Android.
- Historial: el repositorio muestra al menos 16 commits del curso.

## 2. Resultado de la aplicación
![Listado remoto de tareas](capturas/01-lista.png)
Muestra la pantalla principal con las tareas cargadas, controles para buscar por título o filtrar solo pendientes, botón para limpiar filtros y acceso a crear una nueva tarea.

![Detalle de una tarea](capturas/02-detalle.png)
Muestra la información detallada de una tarea seleccionada y las acciones disponibles para gestionar su estado, edición o eliminación.

![Formulario y validación](capturas/03-formulario.png)
Muestra el formulario de tareas con campos de entrada, selección de prioridad y validación antes de confirmar el guardado.

![Error recuperable y Reintentar](capturas/04-error.png)
Muestra la respuesta ante un fallo de carga o filtro sin coincidencias y la recuperación del flujo mediante la acción correspondiente.

## 3. Cómo funciona
- Arquitectura: View → ViewModel → Repository → TaskApiService → API.
- API y endpoint utilizado: API REST consumida con `dio` mediante `TaskApiService` (`GET`, `POST`, `PUT`/`PATCH`, `DELETE` según la operación configurada, mapeando los campos JSON de cada tarea al modelo `Task`).
- Flujo comprobado: carga y listado de tareas, apertura del detalle de una tarea, creación/edición mediante formulario, búsqueda/filtrado con limpieza y recuperación ante error.
- Pruebas: `dart format lib test`, `flutter analyze` y `flutter test` ejecutados sin errores antes de generar el APK release.
- Limitación conocida: cuando se usa una API pública de pruebas como JSONPlaceholder, las operaciones de escritura simulan respuestas exitosas en el servidor pero no persisten cambios de forma permanente en el backend remoto, y el nombre del usuario solo se guarda localmente en el dispositivo.