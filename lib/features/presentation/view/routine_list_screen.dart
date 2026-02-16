import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:routine_demo/features/presentation/view/routine_player_screen.dart';
import 'package:routine_demo/features/presentation/view/widgets/task_tile.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_colors.dart';
import '../viewmodel/routine_viewmodel.dart';

/// Routine overview screen that lists tasks in the routine.
///
/// - Displays 3–5 sample tasks with a title and micro-step count.
/// - Provides a "Start Routine" button at the bottom to begin the routine.
/// - Resets the routine state before navigating to the player screen.
class RoutineListScreen extends StatelessWidget {
  const RoutineListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<RoutineViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          AppStrings.appTitle,
          style: AppTextStyles.title,
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: vm.tasks.length,
                  itemBuilder: (context, index) {
                    final task = vm.tasks[index];
                    return TaskTile(
                      title: task.title,
                      steps: task.microSteps,
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    vm.resetRoutine();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RoutinePlayerScreen(),
                      ),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppSizes.paddingMedium,
                    ),
                    child: Text(
                      AppStrings.startRoutine,
                      style: AppTextStyles.button,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
