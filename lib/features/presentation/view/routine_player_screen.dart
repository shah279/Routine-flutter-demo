import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:routine_demo/core/constants/app_colors.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../viewmodel/routine_viewmodel.dart';

/// Routine player screen that presents one task at a time.
///
/// - Shows the task title and all micro-steps together.
/// - Uses a gentle fade (300–400ms) when switching between tasks.
/// - "Next" advances to the next task; "Finish" resets and returns.
class RoutinePlayerScreen extends StatelessWidget {
  const RoutinePlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RoutineViewModel>();
    final task = vm.currentTask;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: AppSizes.paddingMedium),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: AnimatedSwitcher(
                    duration: AppDurations.fade,
                    transitionBuilder: (child, animation) =>
                        FadeTransition(opacity: animation, child: child),
                    child: ConstrainedBox(
                      key: ValueKey(vm.currentIndex),
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            task.title,
                            style: AppTextStyles.title,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSizes.paddingLarge),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(task.descriptions.length,
                                    (i) {
                                  final step = task.descriptions[i];

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${i + 1}.',
                                          style: AppTextStyles.secondary,
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          child: Text(
                                            step,
                                            style: AppTextStyles.secondary,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSizes.paddingMedium),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (vm.isLastTask) {
                        vm.resetRoutine();
                        Navigator.pop(context);
                      } else {
                        vm.next();
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSizes.paddingMedium,
                      ),
                      child: Text(
                        vm.isLastTask ? AppStrings.finish : AppStrings.next,
                        style: AppTextStyles.button,
                      ),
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
