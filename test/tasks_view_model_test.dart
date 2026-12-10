import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/core/task_failure.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

void main() {
  test('lista vacía después de cargar cero tareas', () async {
    final model = TasksViewModel(FakeTaskRepository([]));
    await model.loadTasks();
    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('expone error legible cuando falla la carga', () async {
    final model = TasksViewModel(
      FakeTaskRepository(
        [],
        failureOnGet: const TaskFailure('Revisa tu conexión a internet.'),
      ),
    );
    await model.loadTasks();
    expect(model.tasks, isEmpty);
    expect(model.isEmpty, isFalse);
    expect(model.errorMessage, 'Revisa tu conexión a internet.');
  });
}
