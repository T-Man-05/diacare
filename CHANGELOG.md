# Changelog

Format follows [Keep a Changelog](https://keepachangelog.com/); versions follow [Semantic Versioning](https://semver.org/).

## [1.0.0]

### Added
- CI for the backend (Ruff, pytest) and the app (format, analyze, test, debug APK build).
- README, API documentation pointers, Dockerfile, contributing guide, issue and pull request templates.
- Settings tests for the SECRET_KEY requirement.

### Changed
- The API base URL is set with `--dart-define=API_BASE_URL` instead of a hard-coded LAN address and a bundled `.env` asset.
- Django now refuses to start without `SECRET_KEY` unless `DEBUG` is on.
- Backend tests build their database from migrations instead of relying on a committed SQLite file.
- Dart package renamed from `diabetic_monitoring_app` to `diacare`.
- Backend formatted with Ruff; chat errors are logged instead of printed; development tools split into `requirements-dev.txt`.

### Removed
- A nested copy of a git folder (490 files), IDE files, committed databases and unused Supabase leftovers.
- Unused packages: supabase_flutter, google_generative_ai, sqflite, crypto, path, flutter_dotenv.
