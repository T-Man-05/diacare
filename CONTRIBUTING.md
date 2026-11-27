# Contributing

1. Open an issue first for anything larger than a small fix.
2. Backend: `cd backend && pip install -r requirements-dev.txt && ruff check . && ruff format --check . && pytest`.
3. App: `flutter pub get && dart format lib test && flutter analyze && flutter test`.
4. Add tests for new behaviour. Never commit `.env` files, databases or health data.
5. Keep pull requests focused and describe what you tested on a device.
