import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_text_styles.dart';

/// A single row item used in the routine list.
///
/// Displays:
/// - Task [title]
/// - Micro-step count as "[steps] steps"
///
/// Visual style:
/// - Warm card background using [AppColors.card]
/// - Soft rounded corners using [AppSizes.borderRadius]
class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.title,
    required this.steps,
  });

  final String title;
  final int steps;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingMedium),
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.body),
          Text(
            '$steps ${AppStrings.steps}',
            style: AppTextStyles.secondary,
          ),
        ],
      ),
    );
  }
}
