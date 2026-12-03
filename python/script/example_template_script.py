#!/usr/bin/env python3
"""Print a greeting for a name."""

import argparse
import logging
import sys
from collections.abc import Sequence

logger = logging.getLogger(__name__)


def build_greeting(name: str) -> str:
    """Return a greeting for name, ignoring surrounding whitespace.

    Raises:
        ValueError: name is empty or whitespace.
    """
    stripped_name = name.strip()
    if not stripped_name:
        raise ValueError("name must not be empty")
    return f"Hello, {stripped_name}."


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Print a greeting for a name.")
    parser.add_argument("name", help="name to greet")
    parser.add_argument("-v", "--verbose", action="store_true", help="enable debug logging")
    args = parser.parse_args(argv)
    logging.basicConfig(
        level=logging.DEBUG if args.verbose else logging.INFO,
        format="%(levelname)s %(message)s",
    )
    try:
        greeting = build_greeting(args.name)
    except ValueError as error:
        parser.error(str(error))
    logger.debug("Built greeting for %r", args.name)
    print(greeting)
    return 0


if __name__ == "__main__":
    sys.exit(main())
