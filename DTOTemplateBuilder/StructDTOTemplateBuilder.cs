using MinecraftLanguageModelLibrary.Data;
using MinecraftLanguageServer.Interface;
using MinecraftLanguageServer.Service;
using MinecraftLanguageServer.Utility;

namespace MinecraftLanguageServer.DTOTemplateBuilder
{
    public class StructDTOTemplateBuilder(DocumentDTOTemplateBuildStrategyRegistry registry) : IDocumentDTOTemplateBuildStrategy
    {
        #region Field
        private DocumentDTOTemplateBuildStrategyRegistry registry = registry;
        #endregion

        #region Method
        public MetaTypeEditorFieldDTO Build(MetaType schema, string fieldName = "", bool isRequired = false, string watermark = "", HashSet<MetaType>? visitor = null)
        {
            var currentDTO = MetaTypeEditorFieldDTODefaultBuilder.BuildDefault(schema, fieldName, isRequired, watermark);
            currentDTO.Children = [];
            if (schema.FieldList is not null)
            {
                foreach (var metaField in schema.FieldList)
                {
                    // 从 MetaField 提取字段名、必填、注释
                    bool childRequired = metaField.IsRequired;
                    string childWatermark = metaField.Name;
                    var childBuilder = registry.Get(metaField.Type.Kind);
                    // 递归生成子字段 DTO
                    var childDTO = childBuilder.Build(metaField.Type, metaField.Name, childRequired, childWatermark);
                    // 字段自身的注解（#[until] / #[id] / #[color] / #[since] …）挂在 MetaField 上，不在类型上，
                    // 必须显式搬到子级模板：漏掉这一步，版本过滤与资源枚举都拿不到这些注解
                    //（advancement 触发器的 item: #[until="1.20"] 就是这么丢的）
                    childDTO.FeatureMap ??= [];
                    //版本校验是逐节点独立的：字段没有自己的 since/until 时，
                    //不能把所属类型的版本门控留在字段上（否则整支的版本条件会压到字段）
                    bool ownSince = metaField.AttributeList?.ContainsKey("since") == true;
                    bool ownUntil = metaField.AttributeList?.ContainsKey("until") == true;
                    if (!ownSince)
                    {
                        childDTO.FeatureMap.Remove("since");
                    }
                    if (!ownUntil)
                    {
                        childDTO.FeatureMap.Remove("until");
                    }
                    if (metaField.AttributeList is { Count: > 0 })
                    {
                        foreach (var pair in metaField.AttributeList)
                        {
                            childDTO.FeatureMap[pair.Key] = pair.Value;
                        }
                    }
                    currentDTO.Children.Add(childDTO);
                }
            }
            return currentDTO;
        } 
        #endregion
    }
}
