# MVVM Folder Structure

This document describes the MVVM (Model-View-ViewModel) architecture folder structure for this Flutter mobile project.

## Directory Structure

```
lib/
├── models/
│   ├── user_model.dart
│   └── ...
├── views/
│   ├── screens/
│   │   ├── home_screen.dart
│   │   └── ...
│   └── widgets/
│       └── ...
├── viewmodels/
│   ├── home_viewmodel.dart
│   └── ...
├── repositories/
│   ├── user_repository.dart
│   └── ...
├── services/
│   ├── api_service.dart
│   └── ...
├── routes/
│   ├── app_routes.dart
│   └── ...
├── utils/
│   ├── constants.dart
│   ├── extensions.dart
│   └── helpers.dart
└── widgets/
    ├── common/
    │   ├── custom_button.dart
    │   ├── custom_text_field.dart
    │   └── ...
    └── ...
```

## Folder Descriptions

| Folder | Purpose |
|--------|---------|
| `models/` | Data classes and entities that represent the structure of data in the application |
| `views/` | UI layer containing screens and view-specific widgets |
| `viewmodels/` | Business logic and state management, acts as a bridge between models and views |
| `repositories/` | Data layer abstraction that manages data sources (API, local database, etc.) |
| `services/` | External service integrations (API calls, Firebase, local storage, etc.) |
| `routes/` | Navigation and routing configuration |
| `utils/` | Utility classes, constants, extensions, and helper functions |
| `widgets/` | Reusable UI components shared across the application |

## MVVM Flow

```
View (UI) ←→ ViewModel (Logic/State) ←→ Repository ←→ Services/API
                ↓
            Models (Data)
```

## Best Practices

1. **Models**: Keep them simple and focused on data representation
2. **Views**: Should only contain UI logic, no business logic
3. **ViewModels**: Handle all business logic and state management
4. **Repositories**: Single source of truth for data operations
5. **Services**: Handle external dependencies and API calls
6. **Widgets**: Make components reusable and modular
