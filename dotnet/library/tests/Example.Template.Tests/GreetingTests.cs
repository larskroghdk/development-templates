namespace Example.Template.Tests;

public class GreetingTests
{
    [Fact]
    public void CreateRemovesSurroundingWhitespace()
    {
        Assert.Equal("Hello, Ada.", Greeting.Create("  Ada "));
    }

    [Theory]
    [InlineData("")]
    [InlineData("   ")]
    [InlineData("\t\n")]
    public void CreateRejectsBlankName(string name)
    {
        Assert.Throws<ArgumentException>(() => Greeting.Create(name));
    }

    [Fact]
    public void CreateRejectsNullName()
    {
        Assert.Throws<ArgumentNullException>(() => Greeting.Create(null!));
    }
}
