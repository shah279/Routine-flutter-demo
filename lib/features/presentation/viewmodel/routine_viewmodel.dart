import 'package:flutter/foundation.dart';
import '../../domain/entity/task.dart';
import '../../domain/usecase/get_routine_tasks.dart';

/// ViewModel for the Routine feature.
///
/// Responsibilities:
/// - Loads the routine task list via the domain use case [GetRoutineTasks].
/// - Tracks the currently active task index for the player screen.
/// - Exposes actions to advance to the next task and reset the routine.
class RoutineViewModel extends ChangeNotifier {
  RoutineViewModel({required this.getRoutineTasks}) {
    _tasks = getRoutineTasks();
  }

  final GetRoutineTasks getRoutineTasks;

  late final List<Task> _tasks;

  int _currentIndex = 0;
  int _currentStepIndex = 0;

  List<Task> get tasks => _tasks;

  int get currentIndex => _currentIndex;
  int get currentStepIndex => _currentStepIndex;

  Task get currentTask => _tasks[_currentIndex];
  String get currentStepDescription =>
      currentTask.descriptions[_currentStepIndex];

  bool get isLastStep =>
      _currentStepIndex == currentTask.descriptions.length - 1;
  bool get isLastTask => _currentIndex == _tasks.length - 1;

  /// Advances the routine to the next task and resets the step index to 0.
  void next() {
    _currentIndex++;
    _currentStepIndex = 0;
    notifyListeners();
  }

  /// Resets the routine back to the first task and first step.
  void resetRoutine() {
    _currentIndex = 0;
    _currentStepIndex = 0;
    notifyListeners();
  }
}
