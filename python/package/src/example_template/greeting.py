def build_greeting(name: str) -> str:
    """Return a greeting for name, ignoring surrounding whitespace.

    Raises:
        ValueError: name is empty or whitespace.
    """
    stripped_name = name.strip()
    if not stripped_name:
        raise ValueError("name must not be empty")
    return f"Hello, {stripped_name}."
