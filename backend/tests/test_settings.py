import os
import subprocess
import sys
from pathlib import Path

BACKEND = Path(__file__).resolve().parents[1]
SNIPPET = "import django; from django.conf import settings; print(len(settings.SECRET_KEY))"


def run_settings(**overrides):
    env = {key: value for key, value in os.environ.items() if key != "SECRET_KEY"}
    env.update({"DJANGO_SETTINGS_MODULE": "diacare_api.settings", **overrides})
    return subprocess.run(
        [sys.executable, "-c", SNIPPET], cwd=BACKEND, env=env, capture_output=True, text=True
    )


def test_secret_key_is_required_when_debug_is_off():
    result = run_settings(DEBUG="False")
    assert result.returncode != 0
    assert "SECRET_KEY must be set" in result.stderr


def test_development_key_is_allowed_only_in_debug_mode():
    result = run_settings(DEBUG="True")
    assert result.returncode == 0, result.stderr


def test_explicit_secret_key_is_used():
    result = run_settings(DEBUG="False", SECRET_KEY="x" * 40)
    assert result.stdout.strip() == "40"
