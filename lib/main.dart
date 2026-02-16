import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

import 'features/data/datasource/routine_local_datasource.dart';
import 'features/data/repository/routine_repository_impl.dart';

import 'features/domain/repository/routine_repository.dart';
import 'features/domain/usecase/get_routine_tasks.dart';

import 'features/presentation/view/routine_list_screen.dart';
import 'features/presentation/viewmodel/routine_viewmodel.dart';

/// Entry point for the Routine Demo app.
///
/// Architecture:
/// - Data: RoutineLocalDataSource + RoutineRepositoryImpl
/// - Domain: RoutineRepository (contract) + GetRoutineTasks (use case)
/// - Presentation: RoutineViewModel (MVVM state) + UI screens
///
/// Providers are typed explicitly to ensure correct dependency resolution
void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<RoutineLocalDataSource>(
          create: (_) => RoutineLocalDataSource(),
        ),
        Provider<RoutineRepository>(
          create: (ctx) => RoutineRepositoryImpl(
            ctx.read<RoutineLocalDataSource>(),
          ),
        ),
        Provider<GetRoutineTasks>(
          create: (ctx) => GetRoutineTasks(
            ctx.read<RoutineRepository>(),
          ),
        ),
        ChangeNotifierProvider<RoutineViewModel>(
          create: (ctx) => RoutineViewModel(
            getRoutineTasks: ctx.read<GetRoutineTasks>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const RoutineListScreen(),
    );
  }
}
