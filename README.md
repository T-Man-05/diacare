# DiaCare

> A diabetes management app: log glucose, track medication reminders, see insights and ask an AI assistant.

[![CI](https://github.com/T-Man-05/diacare/actions/workflows/ci.yml/badge.svg)](https://github.com/T-Man-05/diacare/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Flutter](https://img.shields.io/badge/Flutter-3-02569B)
![Django 5](https://img.shields.io/badge/Django-5-092E20)

## Screenshots

<p align="center">
  <img src="docs/images/login.png" width="19%" alt="Login screen">
  <img src="docs/images/home.png" width="19%" alt="Dashboard with glucose, reminder, health cards and chart">
  <img src="docs/images/reminders.png" width="19%" alt="Reminders list">
  <img src="docs/images/insights.png" width="19%" alt="Insights charts">
  <img src="docs/images/profile.png" width="19%" alt="Profile and settings menu">
</p>
<p align="center">
  <img src="docs/images/chat.png" width="19%" alt="AI assistant">
  <img src="docs/images/home-dark.png" width="19%" alt="Dashboard in dark mode">
</p>

Captured from the Flutter web build running against a local backend, signed in as a demo account with a few sample readings and reminders. The Android build is the primary target, so spacing and system UI differ slightly on a phone.

**Website:** <https://benali-islam.github.io/diacare-site/>

**Download:** the Android APK is on the [Releases](https://github.com/T-Man-05/diacare/releases/latest) page. There is no hosted demo: the app needs a DiaCare server, and you set its address on the login screen (see [Getting started](#getting-started)).

## About

People living with diabetes juggle glucose readings, medication times and lifestyle factors, usually across several notebooks and apps. DiaCare keeps them in one place: a Flutter app for the patient and a Django REST API that stores the data and powers the dashboard, insights and chat assistant.

## Features

- **Glucose tracking:** record readings, see charts, statistics and time-in-range analysis against personal minimum and maximum targets.
- **Dashboard and health cards:** a live summary that streams updates from the API.
- **Insights:** analysis of recent readings.
- **Reminders with alarms:** medication and measurement reminders with local notifications and a ringing screen.
- **AI chat assistant:** diabetes questions answered through a server-side proxy to the Groq API, so the key never ships inside the app.
- **Accounts and profile:** registration, JWT login with refresh, diabetic profile (type, treatment, targets) and settings.
- **Three languages:** English, French and Arabic.

## Tech stack

| Part    | Technology                                                                      |
| ------- | ------------------------------------------------------------------------------- |
| App     | Flutter, flutter_bloc, get_it, fl_chart, flutter_local_notifications            |
| API     | Python 3.12, Django 5, Django REST Framework, SimpleJWT, drf-spectacular, Groq  |
| Data    | SQLite for development, PostgreSQL through `DATABASE_URL` for production        |
| Quality | Ruff, pytest, flutter analyze, flutter test, GitHub Actions                     |

## Architecture

```mermaid
flowchart LR
    A[Flutter app] -->|HTTPS + JWT| V[DRF views]
    V --> S[Service layer]
    S --> R[Repositories]
    R --> D[(Database)]
    S -->|chat| G[Groq API]
```

The app follows a layered structure (`lib/blocs`, `lib/domain`, `lib/data`, `lib/pages`). The backend keeps views thin and puts business logic in `services/` and data access in `repositories/`.

## Getting started

### Backend

Prerequisites: Python 3.12.

```bash
cd backend
python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements-dev.txt
cp .env.example .env        # then set SECRET_KEY and, for chat, GROQ_API_KEY
python manage.py migrate
python manage.py runserver
```

`SECRET_KEY` is required unless `DEBUG=True`. API documentation is served at <http://localhost:8000/api/docs/>.

### App

Prerequisites: Flutter 3.38 (the version CI uses; the Android build is on Gradle 8.12, which newer Flutter releases no longer support) and JDK 17.

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000/api/v1
```

A released APK does not need a rebuild to use your server: tap **Server address** on the login screen and enter it (for example `http://192.168.1.20:8000`). `API_BASE_URL` defaults to `http://10.0.2.2:8000/api/v1` on the Android emulator and `http://localhost:8000/api/v1` elsewhere. Use your computer's LAN address for a physical device.

### Docker

`docker compose up --build` starts the API on port 8000 using `backend/.env`. The Docker files are provided but have not been built here, because Docker was not available in the environment used to prepare this release. The default SQLite database inside a container is not persistent, so set `DATABASE_URL` for anything beyond a trial.

## API

Interactive documentation: `/api/docs/` (OpenAPI schema at `/api/schema/`).

| Area      | Endpoints                                                                          |
| --------- | ---------------------------------------------------------------------------------- |
| Auth      | `POST /api/v1/auth/register/`, `/token/`, `/token/refresh/`, `/logout/`            |
| Profile   | `/auth/profile/`, `/auth/diabetic-profile/`, `/auth/settings/`                     |
| Health    | `/health/dashboard/`, `/health/glucose/`, `/health/cards/`, `/health/insights/`    |
| Reminders | `/reminders/`, `/reminders/upcoming/`                                              |
| Chat      | `POST /chat/`, `/chat/history/`, `/chat/sessions/`                                 |

## Running tests

```bash
cd backend && ruff check . && ruff format --check . && pytest      # 41 tests
flutter analyze && flutter test                                      # 33 tests (cubit, cache, login page, translation keys)
```

Both suites were run locally and run in CI on every push.

## Project structure

```text
lib/            Flutter app: blocs, domain, data, pages, widgets, l10n
test/           Flutter tests
assets/         Fonts, translations and demo data
backend/
  apps/         users, health, reminders, chat (Django apps)
  services/     business logic
  repositories/ data access
  utils/        error handling
  tests/        API, repository and settings tests
```

## Deployment

The API is a standard Django project: deploy `backend/` to Render, Fly.io or any host that runs gunicorn, with `SECRET_KEY`, `ALLOWED_HOSTS`, `CORS_ALLOWED_ORIGINS`, `DATABASE_URL` and `GROQ_API_KEY` set. Build the Android app with `flutter build apk --dart-define=API_BASE_URL=https://your-api.example.com/api/v1`.

## Roadmap

See [ROADMAP.md](ROADMAP.md) and [CHANGELOG.md](CHANGELOG.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)

## Authors

**Islam Benali** - [GitHub](https://github.com/BENALI-Islam), with Taha Medjoudj and the original project team.

DiaCare is a tracking aid and does not replace medical advice.
