# example-template

Prints a greeting for a name. Replace this description and `src/example_template/greeting.py` with what the package does.

```sh
pip install .
example-template Ada
```

## Development

Requires Python 3.11 or later and pip 25.1 or later (for `--group`).

```sh
python -m venv .venv
. .venv/bin/activate
python -m pip install --group dev -e .
ruff check . && ruff format --check .
mypy src tests
python -m pytest
```

The development tools are pinned in `[dependency-groups]` in `pyproject.toml`; Dependabot proposes updates.
