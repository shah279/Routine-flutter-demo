import '../../domain/entity/task.dart';

/// Local data source that provides a fixed set of sample routine tasks.
///
/// This is used for the demo implementation (no network/database),
/// and can later be replaced with a persistent or remote data source.
class RoutineLocalDataSource {
  /// Returns a static list of routine tasks with micro-step descriptions.
  List<Task> getTasks() {
    return [
      const Task(
        title: 'Drink Water',
        descriptions: [
          'Take a clean glass and fill it with fresh water.',
          'Drink the water slowly and mindfully.',
        ],
      ),
      const Task(
        title: 'Stretch Body',
        descriptions: [
          'Raise your arms above your head.',
          'Stretch gently to the left side.',
          'Stretch gently to the right side.',
        ],
      ),
      const Task(
        title: 'Deep Breathing',
        descriptions: [
          'Sit comfortably and relax your shoulders.',
          'Inhale deeply for 4 seconds.',
          'Hold your breath for 2 seconds.',
          'Exhale slowly for 6 seconds.',
          'Repeat calmly once more.',
        ],
      ),
      const Task(
        title: 'Write Intentions',
        descriptions: [
          'Take your notebook and pen.',
          'Write one clear intention for today.',
        ],
      ),
    ];
  }
}
