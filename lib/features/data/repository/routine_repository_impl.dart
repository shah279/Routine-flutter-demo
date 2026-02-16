import '../../domain/entity/task.dart';
import '../../domain/repository/routine_repository.dart';
import '../datasource/routine_local_datasource.dart';

/// Data-layer implementation of [RoutineRepository].
///
/// Delegates the task retrieval to a local data source so the domain and
/// presentation layers remain unaware of where the data comes from.
class RoutineRepositoryImpl implements RoutineRepository {
  RoutineRepositoryImpl(this.local);

  final RoutineLocalDataSource local;

  @override
  List<Task> getTasks() => local.getTasks();
}
