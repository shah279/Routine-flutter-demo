# Routine Demo (Flutter)

A small, calm, low-stimulation Flutter demo that showcases a simple “routine player” flow:
- A routine overview screen listing tasks and their micro-step counts
- A routine player screen that walks through tasks with a gentle fade transition

This project is intentionally minimal and easy to review, with a clean, maintainable structure and predictable UI behavior.

---

## What’s Implemented

### Routine Overview Screen
- Displays a list of sample tasks (3–5)
- Each task shows:
    - Title
    - Micro-step count (derived from the number of step descriptions)
- Bottom-aligned **Start Routine** button
- Low-stim visual style (no bright colors, no heavy animations)

### Routine Player Screen
- Navigates from the overview screen via **Start Routine**
- Shows the first task by default
- Displays all micro-steps for the current task on the same screen
- **Next** advances to the next task
- Uses a gentle fade transition between tasks (`AnimatedSwitcher` + `FadeTransition`, ~350ms)
- On the last task, the button becomes **Finish**, resets the routine, and returns to the overview screen

---

## UX and Motion Notes
- Transitions are intentionally lightweight and calm.
- Fade duration is centralized in `AppDurations.fade` (350ms), matching the required 300–400ms range.
- Layout is text-first and list-centric:
    - Task title is centered
    - Micro-steps are presented as a centered list for readability
- Designed to remain stable across device sizes, including iPad Split View widths.

---

## Architecture: Clean + MVVM

This codebase follows a Clean Architecture-inspired separation of concerns, with MVVM for presentation.

### Domain Layer
Contains business rules and abstractions:
- `Task` (entity)
- `RoutineRepository` (contract)
- `GetRoutineTasks` (use case)

The domain layer is independent of Flutter UI and data implementations.

### Data Layer
Contains concrete implementations for acquiring data:
- `RoutineLocalDataSource` provides static demo tasks (no network/database)
- `RoutineRepositoryImpl` implements `RoutineRepository` and delegates to the data source

The data layer can be swapped later (API/DB) without impacting domain/presentation.

### Presentation Layer (MVVM)
Contains UI and state:
- Views: `RoutineListScreen`, `RoutinePlayerScreen`, `TaskTile`
- ViewModel: `RoutineViewModel` (`ChangeNotifier`)

UI reads state via `Provider` and triggers simple actions (`next()`, `resetRoutine()`).

### Why this is “Clean”
- UI does not know where tasks come from (repository abstraction).
- ViewModel does not construct data (use case provides tasks).
- Data layer can change without impacting domain/presentation.

---

## Project Structure (High-Level)

- `lib/core/`
    - `constants/` (colors, sizes, strings, durations)
    - `theme/` (theme + text styles)
- `lib/features/`
    - `data/` (datasource + repository implementation)
    - `domain/` (entity + repository contract + use case)
    - `presentation/` (views/widgets + viewmodel)

---

## State Management
- Uses `provider` + `ChangeNotifier`
- Dependencies are wired in `main.dart` using explicitly typed `Provider<T>` registrations.

---

## Configuration
- `AppColors`: background/text/button tokens
- `AppSizes`: spacing and radius constants
- `AppStrings`: UI copy strings
- `AppDurations`: animation timings (fade)
- `AppTextStyles`: typography system
- `AppTheme.lightTheme`: Material 3 theme configuration

---

## Running the App

### Prerequisites
- Flutter SDK installed (`flutter --version`)
- iOS (optional): Xcode for iOS simulator builds
- Android (optional): Android Studio + Android SDK

### Install dependencies
```bash
flutter pub get
```

### Run
```bash
flutter run
```

### Run on a specific device (optional)
```bash
flutter devices
flutter run -d <device_id>
```

---

## iPad Split View Validation

To evaluate responsiveness and transition smoothness on iPad:
1. Run on an iPad simulator/device
2. Enable Split View and resize to 1/2 and 1/3 widths
3. Verify:
    - Task list remains readable and scrollable
    - Primary actions ("Start Routine", "Next", "Finish") remain reachable
    - Task content does not clip/overflow
    - Fade transitions remain smooth during repeated navigation

---

## Demo Videos

Add two recordings to the repo:

- `docs/videos/ipad.gif` (iPad split view / responsiveness)
- `docs/videos/mobile.gif` (phone flow)

## Demo (GIF)

### iPad (Split View)
![iPad Demo](docs/videos/ipad.gif)

### Mobile
![Mobile Demo](docs/videos/mobile.gif)

