import argparse
import logging
import sys
from collections.abc import Sequence

from example_template.greeting import build_greeting

logger = logging.getLogger(__name__)


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="example-template",
        description="Print a greeting for a name.",
    )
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
