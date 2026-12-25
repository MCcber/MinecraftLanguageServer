using System.Text.Json;
using System.Text.Json.Serialization;

namespace MinecraftLanguageServer.Completion
{
    public sealed class McFunctionCompletionRequest
    {
        public string Prefix { get; set; } = string.Empty;

        public string? Version { get; set; }
    }

    public enum McFunctionCompletionStatus
    {
        Complete,
        Incomplete,
        Error,
        UnsupportedVersion
    }

    public enum McFunctionExpectedTokenKind
    {
        Literal,
        Value,
        Symbol,
        Eof
    }

    public sealed class McFunctionExpectedToken
    {
        public string Symbol { get; set; } = string.Empty;

        public string? Literal { get; set; }

        public McFunctionExpectedTokenKind Kind { get; set; }
    }

    public sealed class McFunctionCoordinateInfo
    {
        public string HelperRule { get; set; } = string.Empty;

        public int Entered { get; set; }

        public int Total { get; set; }
    }

    public enum McFunctionSelectorPosition
    {
        Key,
        Value
    }

    public sealed class McFunctionSelectorInfo
    {
        public McFunctionSelectorPosition Position { get; set; }

        public string? ParameterName { get; set; }
    }

    public sealed class McFunctionCompletionResponse
    {
        public McFunctionCompletionStatus Status { get; set; }

        public List<string> ContextPath { get; set; } = new();

        public List<McFunctionExpectedToken> ExpectedTokens { get; set; } = new();

        public McFunctionCoordinateInfo? Coordinate { get; set; }

        public McFunctionSelectorInfo? Selector { get; set; }

        public string? Message { get; set; }
    }

    public static class McFunctionCompletionJson
    {
        public static readonly JsonSerializerOptions Options = new()
        {
            PropertyNameCaseInsensitive = true,
            DefaultIgnoreCondition = JsonIgnoreCondition.WhenWritingNull,
            WriteIndented = false,
            Converters = { new JsonStringEnumConverter() }
        };
    }
}
