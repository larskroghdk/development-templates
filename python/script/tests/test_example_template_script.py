import subprocess
import sys
from pathlib import Path

import pytest

from example_template_script import build_greeting, main


def test_build_greeting_strips_surrounding_whitespace() -> None:
    assert build_greeting("  Ada ") == "Hello, Ada."


@pytest.mark.parametrize("name", ["", "   ", "\t\n"])
def test_build_greeting_rejects_blank_name(name: str) -> None:
    with pytest.raises(ValueError, match="must not be empty"):
        build_greeting(name)


def test_main_prints_greeting_to_stdout(capsys: pytest.CaptureFixture[str]) -> None:
    assert main(["Ada"]) == 0
    assert capsys.readouterr().out == "Hello, Ada.\n"


def test_main_reports_blank_name_as_usage_error(capsys: pytest.CaptureFixture[str]) -> None:
    with pytest.raises(SystemExit) as exit_info:
        main(["   "])

    captured = capsys.readouterr()
    assert exit_info.value.code == 2
    assert captured.out == ""
    assert "name must not be empty" in captured.err


def test_verbose_run_logs_debug_details_to_stderr() -> None:
    script = Path(__file__).parents[1] / "example_template_script.py"
    result = subprocess.run(
        [sys.executable, str(script), "--verbose", "Ada"],
        capture_output=True,
        text=True,
        check=True,
    )
    assert result.stdout == "Hello, Ada.\n"
    assert "DEBUG Built greeting for 'Ada'" in result.stderr


def test_run_without_verbose_writes_nothing_to_stderr() -> None:
    script = Path(__file__).parents[1] / "example_template_script.py"
    result = subprocess.run(
        [sys.executable, str(script), "Ada"],
        capture_output=True,
        text=True,
        check=True,
    )
    assert result.stdout == "Hello, Ada.\n"
    assert result.stderr == ""
