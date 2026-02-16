/// Domain entity representing a single routine task.
///
/// A task contains:
/// - [title]: short name shown in the routine list and player.
/// - [descriptions]: list of micro-steps shown in the player.
///
/// The micro-step count is derived from [descriptions] via [microSteps].
class Task {
  const Task({
    required this.title,
    required this.descriptions,
  });

  final String title;
  final List<String> descriptions;

  /// Number of micro-steps in this task.
  int get microSteps => descriptions.length;
}
