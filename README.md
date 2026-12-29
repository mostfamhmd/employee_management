# Employee Management

A responsive Flutter app for managing employees on mobile and web, built with
GetX and a feature-first architecture.

## Features

- Employee list with name, email, department and status
- Search by name or email, combined with department and status filters
- Add and edit with validation, sharing one form
- Delete with a confirmation dialog, from the list or the details screen
- Details screen with its own URL on web
- Loading, error (with retry), empty and no-results states
- Cards on narrow screens, a table on wide ones

## Setup

Requires Flutter 3.50 or later.

```bash
flutter pub get
```

Start the mock REST API and leave it running. It needs no account or extra
packages, and its data resets on restart.

```bash
dart run tool/mock_server.dart
```

In a second terminal, run the app:

| Target | Command |
|---|---|
| Web | `flutter run -d chrome` |
| iOS simulator | `flutter run` |
| Android emulator | `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080` |

To use another API, pass its base URL without a trailing slash as
`API_BASE_URL`. It must serve `GET` and `POST` on `/employees`, and `GET`, `PUT`
and `DELETE` on `/employees/:id`, with this shape:

```json
{
  "id": "1",
  "name": "Sara Ali",
  "email": "sara.ali@example.com",
  "department": "Human Resources",
  "status": "active"
}
```

`status` is `active` or `inactive`.

## Tests

```bash
flutter test
```

They cover the repository, the list controller, and the main user flows through
the full app against a fake API. Every screen is also opened at seven sizes, from
a small phone to a desktop, at normal and double text size.

## Architecture

```text
lib/
├── main.dart
├── app.dart                 # GetMaterialApp
├── core/                    # Shared code
│   ├── initial_binding.dart # App-wide dependencies
│   ├── config/              # API base URL, timeout
│   ├── network/             # ApiClient, ApiException
│   ├── routes/              # Route names, pages, back navigation
│   ├── theme/
│   ├── ui/                  # Material export
│   ├── utils/               # Validators
│   └── widgets/             # Reusable widgets
└── features/
    └── employees/
        ├── bindings/        # Dependency injection per screen
        ├── controllers/     # State and logic
        ├── models/          # Employee, EmployeeStatus, departments
        ├── services/        # Endpoints, raw JSON
        ├── repositories/    # JSON <-> models
        └── views/           # Screens and feature widgets
```

Calls go one way: View → Controller → Repository → Service → ApiClient. Every
network failure reaches the controllers as an `ApiException`.

Search and filtering run on the loaded list, which suits a small data set. A
large one would need server-side filtering and pagination.

## Screenshots

### Web

| List | Search |
|---|---|
| ![List](screenshots/web_list.png) | ![Search](screenshots/web_search.png) |
| **Details** | **Edit** |
| ![Details](screenshots/web_details.png) | ![Edit](screenshots/web_edit.png) |

### iOS and Android

| iPhone: list | iPhone: add | Pixel: details | Pixel: delete |
|---|---|---|---|
| ![iPhone list](screenshots/ios_list.png) | ![iPhone add](screenshots/ios_add.png) | ![Pixel details](screenshots/android_details.png) | ![Pixel delete](screenshots/android_delete.png) |

| iPhone landscape | Pixel landscape |
|---|---|
| ![iPhone landscape](screenshots/ios_landscape.png) | ![Pixel landscape](screenshots/android_landscape.png) |

### Mobile layout in the browser

| List | Details | Add | Validation |
|---|---|---|---|
| ![List](screenshots/mobile_list.png) | ![Details](screenshots/mobile_details.png) | ![Add](screenshots/mobile_add.png) | ![Validation](screenshots/mobile_validation.png) |

| Delete | Empty | Error |
|---|---|---|
| ![Delete](screenshots/mobile_delete.png) | ![Empty](screenshots/mobile_empty.png) | ![Error](screenshots/mobile_error.png) |
