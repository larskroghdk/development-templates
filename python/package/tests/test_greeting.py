import pytest

from example_template import build_greeting


def test_build_greeting_strips_surrounding_whitespace() -> None:
    assert build_greeting("  Ada ") == "Hello, Ada."


@pytest.mark.parametrize("name", ["", "   ", "\t\n"])
def test_build_greeting_rejects_blank_name(name: str) -> None:
    with pytest.raises(ValueError, match="must not be empty"):
        build_greeting(name)
