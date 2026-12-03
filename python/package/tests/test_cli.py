import subprocess
import sys

import pytest

from example_template.__main__ import main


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
    result = subprocess.run(
        [sys.executable, "-m", "example_template", "--verbose", "Ada"],
        capture_output=True,
        text=True,
        check=True,
    )
    assert result.stdout == "Hello, Ada.\n"
    assert "DEBUG Built greeting for 'Ada'" in result.stderr


def test_run_without_verbose_writes_nothing_to_stderr() -> None:
    result = subprocess.run(
        [sys.executable, "-m", "example_template", "Ada"],
        capture_output=True,
        text=True,
        check=True,
    )
    assert result.stdout == "Hello, Ada.\n"
    assert result.stderr == ""
