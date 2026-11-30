using FluentAssertions;
using Moq;
using WindowsInput;
using WindowsMcp.Abstractions.Models;
using WindowsMcp.Services;
using Xunit;
// H.InputSimulator also exposes a WindowsInput.MouseButton enum.
using MouseButton = WindowsMcp.Abstractions.Models.MouseButton;

namespace WindowsMcp.Tests.Services;

/// <summary>
/// A fact that runs only when WINDOWS_MCP_REAL_INPUT is 1. It moves the real cursor and clicks on the desktop.
/// </summary>
public sealed class RealInputFactAttribute : FactAttribute
{
    public RealInputFactAttribute()
    {
        if (Environment.GetEnvironmentVariable("WINDOWS_MCP_REAL_INPUT") != "1")
            Skip = "Real desktop input. Set WINDOWS_MCP_REAL_INPUT=1 to run.";
    }
}

public class InputServiceTests
{
    // The message of the exception that H.InputSimulator throws when SendInput sends fewer inputs than asked,
    // for example in a session with no input desktop.
    private const string Refused = "Some simulated input commands were not sent successfully.";

    private readonly Mock<IKeyboardSimulator> _keyboard = new();
    private readonly Mock<IMouseSimulator> _mouse = new();

    private InputService Service() => new(_keyboard.Object, _mouse.Object);

    [Fact]
    [Trait("Category", "Unit")]
    public async Task ClickAsync_returns_result_with_correct_coordinates_and_button()
    {
        var result = await Service().ClickAsync(100, 200, MouseButton.Left);
        result.Should().BeEquivalentTo(new ClickResult(100, 200, MouseButton.Left, 1));
        _mouse.Verify(m => m.MoveMouseToPositionOnVirtualDesktop(It.IsAny<double>(), It.IsAny<double>()), Times.Once);
        _mouse.Verify(m => m.LeftButtonClick(), Times.Once);
    }

    [Fact]
    [Trait("Category", "Unit")]
    public async Task TypeAsync_reports_character_count_for_unicode_input()
    {
        var result = await Service().TypeAsync("héllo");
        result.CharsTyped.Should().Be(5);
        _keyboard.Verify(k => k.TextEntry("héllo"), Times.Once);
    }

    [Fact]
    [Trait("Category", "Unit")]
    public async Task ClickAsync_throws_when_the_system_refuses_the_input()
    {
        _mouse.Setup(m => m.MoveMouseToPositionOnVirtualDesktop(It.IsAny<double>(), It.IsAny<double>())).Throws(new Exception(Refused));
        Func<Task> act = () => Service().ClickAsync(1, 1);
        await act.Should().ThrowAsync<Exception>().WithMessage(Refused);
        _mouse.Verify(m => m.LeftButtonClick(), Times.Never);
    }

    [Fact]
    [Trait("Category", "Unit")]
    public async Task TypeAsync_throws_when_the_system_refuses_the_input()
    {
        _keyboard.Setup(k => k.TextEntry(It.IsAny<string>())).Throws(new Exception(Refused));
        Func<Task> act = () => Service().TypeAsync("x");
        await act.Should().ThrowAsync<Exception>().WithMessage(Refused);
    }

    [Fact]
    [Trait("Category", "Unit")]
    public async Task PressShortcutAsync_throws_on_invalid_format()
    {
        Func<Task> act = () => Service().PressShortcutAsync("not+a+real+key");
        await act.Should().ThrowAsync<ArgumentException>();
        _keyboard.VerifyNoOtherCalls();
    }

    [Fact]
    [Trait("Category", "Unit")]
    public async Task TypeAsync_throws_when_cancellation_already_requested()
    {
        using var cts = new CancellationTokenSource();
        cts.Cancel();
        Func<Task> act = () => Service().TypeAsync("hello", cts.Token);
        await act.Should().ThrowAsync<OperationCanceledException>();
        _keyboard.VerifyNoOtherCalls();
    }

    // The one test that sends real input: it moves the cursor to (100,200) and clicks there.
    [RealInputFact]
    [Trait("Category", "Integration")]
    public async Task ClickAsync_sends_real_input_when_opted_in()
    {
        var result = await new InputService().ClickAsync(100, 200, MouseButton.Left);
        result.Should().BeEquivalentTo(new ClickResult(100, 200, MouseButton.Left, 1));
    }
}
