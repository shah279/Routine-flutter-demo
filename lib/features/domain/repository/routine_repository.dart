import '../entity/task.dart';

/// Domain contract for providing routine tasks.
///
/// Implementations may fetch tasks from local sample data, a database,
/// or a remote API without impacting the presentation layer.
abstract class RoutineRepository {
  /// Returns the list of tasks that make up a routine.
  List<Task> getTasks();
}
