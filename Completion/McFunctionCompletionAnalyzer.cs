using Antlr4.Runtime;
using Antlr4.Runtime.Misc;
using Antlr4.Runtime.Tree;
using System.Reflection;
using System.Text;

namespace MinecraftLanguageServer.Completion
{
    public static class McFunctionCompletionAnalyzer
    {
        private const string KeyPlaceholder = "__cbhkcmpl__key__";
        private const string ValuePlaceholder = "__cbhkcmpl__value__";

        private static readonly HashSet<string> ValueTokenNames = new(StringComparer.Ordinal)
        {
            "BooleanValue", "UUID", "SlotRange", "TimeValue", "TypedNumber", "IpAddress",
            "FloatNumber", "Int", "Coordinate", "String", "SingleQuotedString", "Identifier", "ResourceLocation"
        };

        private static readonly Dictionary<string, int> CoordinateHelpers = new(StringComparer.OrdinalIgnoreCase)
        {
            ["blockPosArgument"] = 3,
            ["columnPosArgument"] = 2,
            ["vec2Argument"] = 2,
            ["vec3Argument"] = 3,
            ["rotationArgument"] = 2
        };

        private static readonly string[] DifficultyChoices = ["easy", "hard", "normal", "peaceful"];

        private static readonly HashSet<string> GameruleBooleanNames = new(StringComparer.Ordinal)
        {
            "advance_time", "advance_weather", "allow_entering_nether_using_portals", "block_drops",
            "block_explosion_drop_decay", "command_blocks_work", "command_block_output", "drowning_damage",
            "elytra_movement_check", "ender_pearls_vanish_on_death", "entity_drops", "fall_damage",
            "fire_damage", "forgive_dead_players", "freeze_damage", "global_sound_events",
            "immediate_respawn", "keep_inventory", "lava_source_conversion", "limited_crafting",
            "locator_bar", "log_admin_commands", "mob_drops", "mob_explosion_drop_decay",
            "mob_griefing", "natural_health_regeneration", "player_movement_check",
            "projectiles_can_break_blocks", "pvp", "raids", "reduced_debug_info",
            "send_command_feedback", "show_death_messages", "show_advancement_messages",
            "spawner_blocks_work", "spawn_mobs", "spawn_monsters", "spawn_patrols", "spawn_phantoms",
            "spawn_wandering_traders", "spawn_wardens", "spectators_generate_chunks", "spread_vines",
            "tnt_explodes", "tnt_explosion_drop_decay", "universal_anger", "water_source_conversion"
        };

        private static readonly HashSet<string> GameruleIntegerNames = new(StringComparer.Ordinal)
        {
            "fire_spread_radius_around_player", "max_command_forks", "max_command_sequence_length",
            "max_entity_cramming", "players_nether_portal_creative_delay", "players_nether_portal_default_delay",
            "players_sleeping_percentage", "random_tick_speed", "respawn_radius", "max_block_modifications",
            "max_snow_accumulation_height", "max_minecart_speed"
        };

        private sealed class UnclosedSelectorInfo
        {
            public McFunctionSelectorPosition Position { get; set; }

            public string? ParameterName { get; set; }

            public int BracketIndex { get; set; }

            public int SegmentStartIndex { get; set; }

            public int EqualIndex { get; set; } = -1;
        }

        public static McFunctionCompletionResponse Analyze(string prefix, string? version)
        {
            string safePrefix = prefix ?? string.Empty;
            string requestedVersion = string.IsNullOrWhiteSpace(version) ? "26.4" : version.Trim();
            if (!McFunctionGrammarRegistry.Shared.TryGet(requestedVersion, out McFunctionGrammarEntry entry))
            {
                return new McFunctionCompletionResponse
                {
                    Status = McFunctionCompletionStatus.UnsupportedVersion,
                    Message = "未找到语法版本：" + requestedVersion
                };
            }

            try
            {
                List<IToken> tokens = GetDefaultTokens(entry, safePrefix);
                UnclosedSelectorInfo? selector = DetectUnclosedSelector(tokens);
                if (selector != null)
                {
                    return AnalyzeSelector(entry, safePrefix, tokens, selector);
                }
                return AnalyzeNormal(entry, safePrefix, tokens);
            }
            catch (Exception error)
            {
                return CreateError(error.Message);
            }
        }

        private static McFunctionCompletionResponse AnalyzeNormal(
            McFunctionGrammarEntry entry,
            string prefix,
            List<IToken> tokens)
        {
            Lexer lexer = CreateLexer(entry, prefix);
            CommonTokenStream tokenStream = new(lexer);
            Parser parser = CreateParser(entry, tokenStream);
            parser.RemoveErrorListeners();
            parser.ErrorHandler = new BailErrorStrategy();
            Exception? failure = TryParseCommands(parser, entry.ParserType, out ParserRuleContext? root);
            bool parserComplete = failure == null && root != null;
            bool trailingWhitespace = prefix.Length > 0 && char.IsWhiteSpace(prefix[prefix.Length - 1]);
            McFunctionCompletionResponse? optionalArgument = TryBuildOptionalArgumentResponse(entry, tokens, parserComplete, trailingWhitespace);
            if (optionalArgument != null)
            {
                return optionalArgument;
            }
            if (parserComplete)
            {
                return new McFunctionCompletionResponse
                {
                    Status = McFunctionCompletionStatus.Complete
                };
            }

            if (failure == null)
            {
                return CreateError("语法分析未返回上下文");
            }

            RecognitionException? recognition = FindRecognitionException(failure);
            if (recognition == null)
            {
                return CreateError(failure.Message);
            }

            McFunctionCompletionResponse response = new()
            {
                Status = McFunctionCompletionStatus.Incomplete,
                ContextPath = BuildContextPath(parser, recognition.Context),
                ExpectedTokens = BuildExpectedTokens(parser, recognition)
            };
            response.Coordinate = BuildCoordinate(parser, recognition, response.ExpectedTokens, tokens);
            return response;
        }

        private static McFunctionCompletionResponse AnalyzeSelector(
            McFunctionGrammarEntry entry,
            string prefix,
            List<IToken> tokens,
            UnclosedSelectorInfo selector)
        {
            bool hasKeyTokens = selector.SegmentStartIndex < tokens.Count;
            bool hasValueTokens = selector.EqualIndex >= 0 && selector.EqualIndex + 1 < tokens.Count;
            string suffix;
            string placeholderToFind;
            if (selector.Position == McFunctionSelectorPosition.Key)
            {
                if (hasKeyTokens)
                {
                    suffix = " = " + ValuePlaceholder + " ]";
                    placeholderToFind = ValuePlaceholder;
                }
                else
                {
                    suffix = " " + KeyPlaceholder + " = " + ValuePlaceholder + " ]";
                    placeholderToFind = KeyPlaceholder;
                }
            }
            else
            {
                if (hasValueTokens)
                {
                    suffix = " ]";
                    placeholderToFind = string.Empty;
                }
                else
                {
                    suffix = " " + ValuePlaceholder + " ]";
                    placeholderToFind = ValuePlaceholder;
                }
            }

            List<string> contextPath = new();
            string fullPrefix = prefix + suffix;
            Lexer lexer = CreateLexer(entry, fullPrefix);
            CommonTokenStream tokenStream = new(lexer);
            Parser parser = CreateParser(entry, tokenStream);
            parser.RemoveErrorListeners();
            Exception? failure = TryParseCommands(parser, entry.ParserType, out ParserRuleContext? root);
            if (placeholderToFind.Length > 0 && root != null)
            {
                ITerminalNode? placeholder = FindPlaceholderTerminal(root, placeholderToFind);
                if (placeholder != null)
                {
                    contextPath = BuildContextPathFromTree(parser, placeholder);
                }
            }
            if (contextPath.Count == 0)
            {
                RecognitionException? recognition = FindRecognitionException(failure);
                if (recognition != null)
                {
                    contextPath = BuildContextPath(parser, recognition.Context);
                }
            }

            return new McFunctionCompletionResponse
            {
                Status = McFunctionCompletionStatus.Incomplete,
                ContextPath = contextPath,
                Selector = new McFunctionSelectorInfo
                {
                    Position = selector.Position,
                    ParameterName = selector.ParameterName
                }
            };
        }

        private static McFunctionCoordinateInfo? BuildCoordinate(
            Parser parser,
            RecognitionException recognition,
            List<McFunctionExpectedToken> expectedTokens,
            List<IToken> tokens)
        {
            RuleContext? context = recognition.Context;
            while (context != null)
            {
                string ruleName = GetRuleName(parser, context);
                if (CoordinateHelpers.TryGetValue(ruleName, out int total))
                {
                    int entered = CountCompleteCoordinates(parser, context as ParserRuleContext);
                    return new McFunctionCoordinateInfo
                    {
                        HelperRule = ruleName,
                        Entered = entered,
                        Total = total
                    };
                }
                context = context.Parent;
            }

            bool expectsCoordinate = false;
            foreach (McFunctionExpectedToken token in expectedTokens)
            {
                if (token.Kind == McFunctionExpectedTokenKind.Value && string.Equals(token.Symbol, "Coordinate", StringComparison.Ordinal))
                {
                    expectsCoordinate = true;
                    break;
                }
            }
            if (!expectsCoordinate || tokens.Count == 0)
            {
                return null;
            }

            string lastTokenText = tokens[tokens.Count - 1].Text;
            if (string.Equals(lastTokenText, "rotated", StringComparison.Ordinal))
            {
                return new McFunctionCoordinateInfo { HelperRule = "rotationArgument", Entered = 0, Total = 2 };
            }
            if (string.Equals(lastTokenText, "positioned", StringComparison.Ordinal))
            {
                return new McFunctionCoordinateInfo { HelperRule = "vec3Argument", Entered = 0, Total = 3 };
            }
            if (string.Equals(lastTokenText, "facing", StringComparison.Ordinal))
            {
                return new McFunctionCoordinateInfo { HelperRule = "vec3Argument", Entered = 0, Total = 3 };
            }
            return null;
        }

        private static int CountCompleteCoordinates(Parser parser, ParserRuleContext? helperContext)
        {
            if (helperContext?.children == null)
            {
                return 0;
            }
            int count = 0;
            foreach (IParseTree child in helperContext.children)
            {
                if (child is not ParserRuleContext coordinateContext)
                {
                    continue;
                }
                if (!string.Equals(GetRuleName(parser, coordinateContext), "coordinateValue", StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }
                IToken? start = coordinateContext.Start;
                IToken? stop = coordinateContext.Stop;
                if (start != null && stop != null && start.TokenIndex >= 0 && stop.TokenIndex >= start.TokenIndex)
                {
                    count++;
                }
            }
            return count;
        }

        private static UnclosedSelectorInfo? DetectUnclosedSelector(List<IToken> tokens)
        {
            UnclosedSelectorInfo? result = null;
            for (int i = 0; i + 2 < tokens.Count; i++)
            {
                if (!string.Equals(tokens[i].Text, "@", StringComparison.Ordinal))
                {
                    continue;
                }
                if (!IsSelectorName(tokens[i + 1].Text))
                {
                    continue;
                }
                if (!string.Equals(tokens[i + 2].Text, "[", StringComparison.Ordinal))
                {
                    continue;
                }
                int bracketIndex = i + 2;
                if (IsBracketBalanced(tokens, bracketIndex))
                {
                    continue;
                }
                result = BuildUnclosedSelectorInfo(tokens, bracketIndex);
            }
            return result;
        }

        private static bool IsSelectorName(string? text)
        {
            if (string.IsNullOrEmpty(text) || text!.Length > 16)
            {
                return false;
            }
            if (!char.IsLetter(text[0]))
            {
                return false;
            }
            for (int i = 1; i < text.Length; i++)
            {
                if (!char.IsLetterOrDigit(text[i]) && text[i] != '_')
                {
                    return false;
                }
            }
            return true;
        }

        private static bool IsBracketBalanced(List<IToken> tokens, int bracketIndex)
        {
            int depth = 0;
            for (int i = bracketIndex; i < tokens.Count; i++)
            {
                string text = tokens[i].Text;
                if (string.Equals(text, "[", StringComparison.Ordinal))
                {
                    depth++;
                }
                else if (string.Equals(text, "]", StringComparison.Ordinal))
                {
                    depth--;
                    if (depth == 0)
                    {
                        return true;
                    }
                }
            }
            return false;
        }

        private static UnclosedSelectorInfo BuildUnclosedSelectorInfo(List<IToken> tokens, int bracketIndex)
        {
            int segmentStart = bracketIndex + 1;
            int nesting = 0;
            for (int i = bracketIndex + 1; i < tokens.Count; i++)
            {
                string text = tokens[i].Text;
                if (IsOpeningToken(text))
                {
                    nesting++;
                }
                else if (IsClosingToken(text))
                {
                    if (nesting > 0)
                    {
                        nesting--;
                    }
                }
                else if (string.Equals(text, ",", StringComparison.Ordinal) && nesting == 0)
                {
                    segmentStart = i + 1;
                }
            }

            int equalIndex = -1;
            int segmentDepth = 0;
            for (int i = segmentStart; i < tokens.Count; i++)
            {
                string text = tokens[i].Text;
                if (IsOpeningToken(text))
                {
                    segmentDepth++;
                }
                else if (IsClosingToken(text))
                {
                    if (segmentDepth > 0)
                    {
                        segmentDepth--;
                    }
                }
                else if (string.Equals(text, "=", StringComparison.Ordinal) && segmentDepth == 0)
                {
                    equalIndex = i;
                    break;
                }
            }

            UnclosedSelectorInfo info = new()
            {
                BracketIndex = bracketIndex,
                SegmentStartIndex = segmentStart,
                EqualIndex = equalIndex
            };
            if (equalIndex < 0)
            {
                info.Position = McFunctionSelectorPosition.Key;
                return info;
            }

            info.Position = McFunctionSelectorPosition.Value;
            System.Text.StringBuilder keyBuilder = new();
            for (int i = segmentStart; i < equalIndex; i++)
            {
                keyBuilder.Append(tokens[i].Text);
            }
            string key = keyBuilder.ToString().Trim();
            info.ParameterName = key.Length > 0 ? key : null;
            return info;
        }

        private static bool IsOpeningToken(string text)
        {
            return string.Equals(text, "[", StringComparison.Ordinal)
                || string.Equals(text, "{", StringComparison.Ordinal)
                || string.Equals(text, "(", StringComparison.Ordinal);
        }

        private static bool IsClosingToken(string text)
        {
            return string.Equals(text, "]", StringComparison.Ordinal)
                || string.Equals(text, "}", StringComparison.Ordinal)
                || string.Equals(text, ")", StringComparison.Ordinal);
        }

        private static McFunctionCompletionResponse? TryBuildOptionalArgumentResponse(
            McFunctionGrammarEntry entry,
            List<IToken> tokens,
            bool parserComplete,
            bool trailingWhitespace)
        {
            if (tokens.Count == 0)
            {
                return null;
            }
            string command = tokens[0].Text ?? string.Empty;
            if (string.Equals(command, "difficulty", StringComparison.OrdinalIgnoreCase))
            {
                if (tokens.Count == 1)
                {
                    if (!trailingWhitespace)
                    {
                        return null;
                    }
                }
                else if (IsDifficultyChoice(tokens[1].Text ?? string.Empty))
                {
                    return null;
                }
                return BuildDifficultyResponse();
            }
            if (string.Equals(command, "kill", StringComparison.OrdinalIgnoreCase))
            {
                if (tokens.Count == 1 && trailingWhitespace && parserComplete)
                {
                    return new McFunctionCompletionResponse
                    {
                        Status = McFunctionCompletionStatus.Incomplete,
                        ContextPath = new List<string> { "entityArgument", "killRadical", "commands" },
                        ExpectedTokens = new List<McFunctionExpectedToken>
                        {
                            new McFunctionExpectedToken
                            {
                                Symbol = "Selector",
                                Kind = McFunctionExpectedTokenKind.Value
                            }
                        }
                    };
                }
                return null;
            }
            if (string.Equals(command, "gamerule", StringComparison.OrdinalIgnoreCase)
                && entry.ParserType == typeof(global::MCCommandParser))
            {
                if (tokens.Count < 2)
                {
                    return null;
                }
                if (parserComplete)
                {
                    if (!trailingWhitespace || tokens.Count != 2)
                    {
                        return null;
                    }
                }
                else
                {
                    if (tokens.Count == 2 && !trailingWhitespace)
                    {
                        return null;
                    }
                    if (tokens.Count != 2 && tokens.Count != 3)
                    {
                        return null;
                    }
                }
                string ruleName = NormalizeGameruleName(tokens[1].Text ?? string.Empty);
                if (GameruleBooleanNames.Contains(ruleName))
                {
                    return BuildGameruleValueResponse("boolArgument", "BooleanValue");
                }
                if (GameruleIntegerNames.Contains(ruleName))
                {
                    return BuildGameruleValueResponse("integerArgument", "Int");
                }
            }
            return null;
        }

        private static bool IsDifficultyChoice(string text)
        {
            foreach (string choice in DifficultyChoices)
            {
                if (string.Equals(text, choice, StringComparison.OrdinalIgnoreCase))
                {
                    return true;
                }
            }
            return false;
        }

        private static McFunctionCompletionResponse BuildDifficultyResponse()
        {
            List<McFunctionExpectedToken> expected = new();
            foreach (string choice in DifficultyChoices)
            {
                expected.Add(new McFunctionExpectedToken
                {
                    Symbol = choice,
                    Literal = choice,
                    Kind = McFunctionExpectedTokenKind.Literal
                });
            }
            return new McFunctionCompletionResponse
            {
                Status = McFunctionCompletionStatus.Incomplete,
                ContextPath = new List<string> { "difficultyRadical", "commands" },
                ExpectedTokens = expected
            };
        }

        private static McFunctionCompletionResponse BuildGameruleValueResponse(string argumentRule, string valueSymbol)
        {
            return new McFunctionCompletionResponse
            {
                Status = McFunctionCompletionStatus.Incomplete,
                ContextPath = new List<string> { argumentRule, "gameruleRadical", "commands" },
                ExpectedTokens = new List<McFunctionExpectedToken>
                {
                    new McFunctionExpectedToken
                    {
                        Symbol = valueSymbol,
                        Kind = McFunctionExpectedTokenKind.Value
                    }
                }
            };
        }

        private static string NormalizeGameruleName(string raw)
        {
            string name = raw.Trim();
            int colon = name.IndexOf(':');
            if (colon >= 0)
            {
                name = name.Substring(colon + 1);
            }
            else if (name.StartsWith("minecraft", StringComparison.OrdinalIgnoreCase) && name.Length > 9 && char.IsUpper(name[9]))
            {
                name = name.Substring(9);
            }
            StringBuilder builder = new();
            for (int index = 0; index < name.Length; index++)
            {
                char current = name[index];
                if (char.IsUpper(current))
                {
                    if (index > 0 && builder.Length > 0 && builder[builder.Length - 1] != '_')
                    {
                        builder.Append('_');
                    }
                    builder.Append(char.ToLowerInvariant(current));
                }
                else
                {
                    builder.Append(current);
                }
            }
            return builder.ToString().ToLowerInvariant();
        }

        private static List<IToken> GetDefaultTokens(McFunctionGrammarEntry entry, string prefix)
        {
            Lexer lexer = CreateLexer(entry, prefix);
            CommonTokenStream tokenStream = new(lexer);
            tokenStream.Fill();
            List<IToken> tokens = new();
            foreach (IToken token in tokenStream.GetTokens())
            {
                if (token.Channel != TokenConstants.DefaultChannel || token.Type == TokenConstants.EOF)
                {
                    continue;
                }
                tokens.Add(token);
            }
            return tokens;
        }

        private static Lexer CreateLexer(McFunctionGrammarEntry entry, string text)
        {
            object? instance = Activator.CreateInstance(entry.LexerType, new object[] { new AntlrInputStream(text) });
            if (instance is not Lexer lexer)
            {
                throw new InvalidOperationException("无法创建词法分析器：" + entry.LexerType.FullName);
            }
            lexer.RemoveErrorListeners();
            return lexer;
        }

        private static Parser CreateParser(McFunctionGrammarEntry entry, CommonTokenStream tokenStream)
        {
            object? instance = Activator.CreateInstance(entry.ParserType, new object[] { tokenStream });
            if (instance is not Parser parser)
            {
                throw new InvalidOperationException("无法创建语法分析器：" + entry.ParserType.FullName);
            }
            return parser;
        }

        private static Exception? TryParseCommands(Parser parser, Type parserType, out ParserRuleContext? context)
        {
            context = null;
            MethodInfo? method = parserType.GetMethod("commands", BindingFlags.Public | BindingFlags.Instance, null, Type.EmptyTypes, null);
            if (method == null)
            {
                return new MissingMethodException(parserType.FullName, "commands");
            }
            try
            {
                context = method.Invoke(parser, null) as ParserRuleContext;
                return null;
            }
            catch (TargetInvocationException error)
            {
                return error.InnerException ?? error;
            }
            catch (Exception error)
            {
                return error;
            }
        }

        private static RecognitionException? FindRecognitionException(Exception? error)
        {
            Exception? current = error;
            while (current != null)
            {
                if (current is RecognitionException recognition)
                {
                    return recognition;
                }
                current = current.InnerException;
            }
            return null;
        }

        private static List<string> BuildContextPath(Parser parser, RuleContext? context)
        {
            List<string> path = new();
            RuleContext? current = context;
            while (current != null)
            {
                string ruleName = GetRuleName(parser, current);
                if (ruleName.Length > 0)
                {
                    path.Add(ruleName);
                }
                current = current.Parent;
            }
            return path;
        }

        private static List<string> BuildContextPathFromTree(Parser parser, IParseTree node)
        {
            List<string> path = new();
            IParseTree? current = node.Parent;
            while (current != null)
            {
                if (current is ParserRuleContext ruleContext)
                {
                    string ruleName = GetRuleName(parser, ruleContext);
                    if (ruleName.Length > 0)
                    {
                        path.Add(ruleName);
                    }
                }
                current = current.Parent;
            }
            return path;
        }

        private static string GetRuleName(Parser parser, RuleContext context)
        {
            int index = context.RuleIndex;
            if (index >= 0 && index < parser.RuleNames.Length)
            {
                return parser.RuleNames[index];
            }
            return string.Empty;
        }

        private static List<McFunctionExpectedToken> BuildExpectedTokens(Parser parser, RecognitionException recognition)
        {
            List<McFunctionExpectedToken> result = new();
            HashSet<int> seen = new();
            IntervalSet expected = recognition.GetExpectedTokens();
            foreach (int tokenType in expected.ToArray())
            {
                if (!seen.Add(tokenType))
                {
                    continue;
                }
                if (tokenType == TokenConstants.EOF)
                {
                    result.Add(new McFunctionExpectedToken
                    {
                        Symbol = "EOF",
                        Kind = McFunctionExpectedTokenKind.Eof
                    });
                    continue;
                }
                if (tokenType < 0)
                {
                    continue;
                }
                IVocabulary vocabulary = parser.Vocabulary;
                string? literalName = vocabulary.GetLiteralName(tokenType);
                string? symbolicName = vocabulary.GetSymbolicName(tokenType);
                if (literalName == null && symbolicName == null)
                {
                    continue;
                }
                string symbolic = symbolicName ?? ("T" + tokenType);
                string? literal = UnquoteLiteral(literalName);
                McFunctionExpectedToken item = new()
                {
                    Symbol = symbolic,
                    Literal = literal
                };
                if (literal != null)
                {
                    item.Kind = McFunctionExpectedTokenKind.Literal;
                }
                else if (ValueTokenNames.Contains(symbolic))
                {
                    item.Kind = McFunctionExpectedTokenKind.Value;
                }
                else
                {
                    item.Kind = McFunctionExpectedTokenKind.Symbol;
                }
                result.Add(item);
            }
            return result;
        }

        private static string? UnquoteLiteral(string? literalName)
        {
            if (string.IsNullOrEmpty(literalName))
            {
                return null;
            }
            string text = literalName!;
            if (text.Length >= 2 && text[0] == '\'' && text[text.Length - 1] == '\'')
            {
                text = text.Substring(1, text.Length - 2);
            }
            return text.Replace("\\'", "'").Replace("\\\\", "\\");
        }

        private static ITerminalNode? FindPlaceholderTerminal(IParseTree tree, string placeholder)
        {
            if (tree is ITerminalNode terminal)
            {
                if (terminal.Symbol != null && string.Equals(terminal.Symbol.Text, placeholder, StringComparison.Ordinal))
                {
                    return terminal;
                }
                return null;
            }
            int childCount = tree.ChildCount;
            for (int i = 0; i < childCount; i++)
            {
                ITerminalNode? found = FindPlaceholderTerminal(tree.GetChild(i), placeholder);
                if (found != null)
                {
                    return found;
                }
            }
            return null;
        }

        private static McFunctionCompletionResponse CreateError(string message)
        {
            return new McFunctionCompletionResponse
            {
                Status = McFunctionCompletionStatus.Error,
                Message = message
            };
        }
    }
}
