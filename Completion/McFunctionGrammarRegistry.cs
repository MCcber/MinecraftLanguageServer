using System.Reflection;

namespace MinecraftLanguageServer.Completion
{
    public sealed class McFunctionGrammarEntry
    {
        public McFunctionGrammarEntry(Type lexerType, Type parserType)
        {
            LexerType = lexerType;
            ParserType = parserType;
        }

        public Type LexerType { get; }

        public Type ParserType { get; }
    }

    public sealed class McFunctionGrammarRegistry
    {
        private static readonly string[] VersionedGrammars =
        {
            "1.14", "1.14.3", "1.14.4", "1.15", "1.15.2",
            "1.16", "1.16.2", "1.17", "1.18", "1.18.2",
            "1.19", "1.19.1", "1.19.3", "1.19.4", "1.20",
            "1.20.2", "1.20.3", "1.20.5", "1.21", "1.21.2",
            "1.21.4", "1.21.5", "1.21.6", "1.21.9", "1.21.11",
            "26.1", "26.2", "26.3"
        };

        private readonly Dictionary<string, McFunctionGrammarEntry> entries =
            new(StringComparer.OrdinalIgnoreCase);

        private McFunctionGrammarRegistry()
        {
            entries["26.4"] = new McFunctionGrammarEntry(typeof(global::MCCommandLexer), typeof(global::MCCommandParser));
            Assembly assembly = typeof(McFunctionGrammarRegistry).Assembly;
            foreach (string version in VersionedGrammars)
            {
                string namespaceName = "MinecraftLanguageServer.CommandParsers.V" + version.Replace('.', '_');
                Type? lexerType = assembly.GetType(namespaceName + ".MCCommandLexer", false);
                Type? parserType = assembly.GetType(namespaceName + ".MCCommandParser", false);
                if (lexerType != null && parserType != null)
                {
                    entries[version] = new McFunctionGrammarEntry(lexerType, parserType);
                }
            }
        }

        public static McFunctionGrammarRegistry Shared { get; } = new();

        public bool TryGet(string? version, out McFunctionGrammarEntry entry)
        {
            string key = string.IsNullOrWhiteSpace(version) ? "26.4" : version.Trim();
            return entries.TryGetValue(key, out entry!);
        }
    }
}
