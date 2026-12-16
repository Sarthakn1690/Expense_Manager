# Smart Expense Manager

An Android expense tracking application built using **Flutter and Dart**, with SQLite for local expense storage and a Python Flask backend for expense analytics.

## Application Screenshots

![Add Expense](assests/Add%20Expense.jpeg)

![Dashboard](assests/Dashboard%20.jpeg)

![Home](assests/Home.jpeg)

![Menu](assests/Menu.jpeg)

![Split Members](assests/Split%20Members%20.jpeg)


## About the Project

Smart Expense Manager is an Android application designed to help users record, organize, and monitor their daily expenses.

The application uses Flutter and Dart for the Android interface, SQLite for local data persistence, and a Python Flask backend for additional expense storage and spending analytics.

## Features

- **Expense Management:** Add expenses with an amount, category, date, and note.
- **Expense Categorization:** Organize spending into categories such as Food, Travel, Shopping, Bills, and Other.
- **Local Database:** Store expense records using SQLite.
- **Expense History:** View previously recorded expenses.
- **Spending Summary:** Calculate total and category-wise expenses.
- **Backend Integration:** Communicate with a Flask REST API.
- **State Management:** Explore Provider, Riverpod, and InheritedWidget approaches.

## Technology Stack

| Component | Technology |
|---|---|
| Android application | Flutter |
| Programming language | Dart |
| UI development | Flutter Widgets |
| State management | Provider, Riverpod, InheritedWidget |
| Local database | SQLite, sqflite |
| Backend | Python, Flask |
| Data analysis | pandas |
| API communication | HTTP |

## Application Architecture

```text
          Android Application
             Flutter / Dart
                   |
          ---------------------
          |                   |
      UI Screens         State Management
          |                   |
          -----------|---------
                     |
              Expense Service
                     |
          ---------------------
          |                   |
      Local SQLite       Flask REST API
          |                   |
      Local Data        Backend SQLite
                              |
                         pandas Analytics
```

## Project Structure

```text
Expense_Manager/
├── android/
├── backend/
│   └── app.py
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── expense.dart
│   ├── providers/
│   │   ├── expense_provider.dart
│   │   └── state_examples.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── add_expense_screen.dart
│   │   └── history_screen.dart
│   └── services/
│       ├── api_service.dart
│       └── database_helper.dart
├── test/
├── pubspec.yaml
└── README.md
```

## Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Android SDK
- Android emulator or physical Android device
- Python 3

### 1. Clone the repository

```bash
git clone https://github.com/Sarthakn1690/Expense_Manager.git
cd Expense_Manager
```

### 2. Install Flutter dependencies

```bash
flutter pub get
```

### 3. Configure and start the backend

```bash
cd backend
pip install Flask pandas
python app.py
```

The Flask backend runs on port `5000`.

### 4. Configure the Android API connection

For an Android emulator, use:

```dart
static const String baseUrl = 'http://10.0.2.2:5000';
```

For a physical Android device, replace the address with your computer's local network IP address. Ensure both devices are connected to the same Wi-Fi network.

### 5. Run the Android application

From the project root:

```bash
flutter run
```

To build an Android APK:

```bash
flutter build apk --release
```

The generated APK can be found at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Backend API

| Method | Endpoint | Description |
|---|---|---|
| POST | `/add` | Add an expense |
| GET | `/expenses` | Retrieve backend expenses |
| GET | `/summary` | Retrieve spending summaries |

## Implementation Notes

- SQLite provides local expense persistence on the Android application.
- The Flask backend provides separate expense storage and summary calculations.
- pandas is used for backend spending analysis.
- Backend requests are handled separately from local database operations.
- Full offline synchronization, authentication, and multi-user support are not implemented in the current version.

## Future Improvements

- Expense visualization with interactive charts.
- Monthly and yearly spending reports.
- Budget planning and expense limits.
- Improved offline synchronization.
- Android APK distribution.



