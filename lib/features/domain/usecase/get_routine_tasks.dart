import '../entity/task.dart';
import '../repository/routine_repository.dart';

/// Use case that retrieves the routine tasks from the [RoutineRepository].
///
/// Keeps the presentation layer independent from the data source details.
class GetRoutineTasks {
  GetRoutineTasks(this.repo);

  final RoutineRepository repo;

  /// Returns the list of tasks for the routine.
  List<Task> call() => repo.getTasks();
}
