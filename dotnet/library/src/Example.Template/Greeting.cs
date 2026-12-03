namespace Example.Template;

/// <summary>Builds greetings.</summary>
public static class Greeting
{
    /// <summary>
    /// Returns a greeting for <paramref name="name"/>, ignoring surrounding whitespace.
    /// </summary>
    /// <param name="name">The name to greet.</param>
    /// <returns>The greeting, for example <c>Hello, Ada.</c></returns>
    /// <exception cref="ArgumentNullException">
    /// <paramref name="name"/> is <see langword="null"/>.
    /// </exception>
    /// <exception cref="ArgumentException">
    /// <paramref name="name"/> is empty or whitespace.
    /// </exception>
    public static string Create(string name)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(name);
        return $"Hello, {name.Trim()}.";
    }
}
