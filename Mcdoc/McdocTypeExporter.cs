using MinecraftLanguageModelLibrary.Data;

namespace MinecraftLanguageServer.Mcdoc
{
    /// <summary>
    /// 原始 mcdoc 类型导出：把 ANTLR visitor 产出的类型图整理成客户端可直接建符号索引的清单。
    /// 与 DTOTemplateBuilder 的关系：那条链产出"UI 模板"（旧管线），这里产出"类型定义"（新求值管线），两者并存。
    /// </summary>
    public static class McdocTypeExporter
    {
        /// <summary>
        /// 收集"字段里内联声明的具名结构体"（`mood_sound?: struct MoodSound { ... }` 这种）。
        /// 它们能被同文档内 use 引用到，也必须进符号表。
        /// </summary>
        public static Dictionary<string, MetaType> CollectNamedStructs(IEnumerable<MetaType> types)
        {
            var result = new Dictionary<string, MetaType>(StringComparer.Ordinal);
            var visited = new HashSet<MetaType>();

            void Walk(IEnumerable<MetaType> current)
            {
                foreach (var meta in current ?? [])
                {
                    if (meta is null || !visited.Add(meta)) continue;
                    if (meta.Kind == MetaTypeKind.Struct && !string.IsNullOrEmpty(meta.Name))
                    {
                        result.TryAdd(meta.Name!, meta);
                    }
                    Walk(meta.FieldList?.Select(field => field.Type) ?? []);
                    Walk([meta.ElementType, meta.BaseType]);
                    Walk(meta.TypeArgumentList ?? []);
                    Walk(meta.UnionOptionList ?? []);
                    Walk(meta.TupleElementTypeList ?? []);
                    Walk(meta.DispatcherCaseList ?? []);
                }
            }

            Walk(types);
            return result;
        }

        /// <summary>
        /// 根类型 + 内联具名结构体（后者能被同一文档内的 use 引用到，必须一起导出）。
        /// </summary>
        public static List<MetaType> CollectTypeDefs(List<MetaType>? roots, Dictionary<string, MetaType>? namedStructs)
        {
            var result = new List<MetaType>(roots?.Count ?? 0);
            if (roots is not null)
            {
                result.AddRange(roots);
            }
            if (namedStructs is not null)
            {
                foreach (var pair in namedStructs)
                {
                    if (pair.Value is not null && !result.Contains(pair.Value))
                    {
                        result.Add(pair.Value);
                    }
                }
            }
            return result;
        }
    }
}
