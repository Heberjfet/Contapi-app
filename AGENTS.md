# CONTAPI - Flutter Expense Tracker

## Project Location
- Flutter project root: `contapi/` (not the repository root `/home/jfet/Documentos/contapi/`)

## Architecture
- **Pattern**: Layered (core/, data/, presentation/)
- **State Management**: Provider with ChangeNotifier
- **Database**: SQLite via sqflite package
- **Entry point**: `lib/main.dart`

## Key Commands
```bash
cd contapi
flutter pub get        # Install dependencies
flutter analyze       # Run static analysis (lint + typecheck)
flutter test           # Run tests
flutter run           # Run app
```

## Data Layer
- Models: `lib/data/models/` (budget.dart, category.dart, transaction.dart)
- Database service: `lib/data/services/database_service.dart`
- Repositories: `lib/data/repositories/repositories.dart`

## Presentation Layer
- Screens: `lib/presentation/screens/` (home, transactions, budgets, settings, onboarding)
- ViewModels: `lib/presentation/viewmodels/app_viewmodel.dart`
- Entry shell: `lib/presentation/screens/main_shell.dart`

## Notes
- Date formatting uses `es_ES` locale (initializeDateFormatting('es_ES'))
- Uses shared_preferences for onboarding state
- Build artifacts in `contapi/build/` (safe to clean with `flutter clean`)
