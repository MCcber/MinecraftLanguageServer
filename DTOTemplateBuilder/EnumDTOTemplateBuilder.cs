using MinecraftLanguageModelLibrary.Data;
using MinecraftLanguageServer.Interface;
using MinecraftLanguageServer.Utility;

namespace MinecraftLanguageServer.DTOTemplateBuilder
{
    public class EnumDTOTemplateBuilder : IDocumentDTOTemplateBuildStrategy
    {
        public MetaTypeEditorFieldDTO Build(MetaType schema, string fieldName = "", bool isRequired = false, string watermark = "", HashSet<MetaType>? visitor = null)
        {
            var currentDTO = MetaTypeEditorFieldDTODefaultBuilder.BuildDefault(schema, fieldName, isRequired, watermark);
            if (schema.EnumMemberList is not null)
            {
                currentDTO.EnumOptionList = new(schema.EnumMemberList);
                // 开放 id 枚举（#[id] enum(string) {}）成员表可以为空：此时没有"第一个成员"可选，
                // 但候选表本身要留下（空表 ≠ 不是枚举编辑器）。
                if (currentDTO.EnumOptionList.Count > 0)
                {
                    currentDTO.SelectedEnumOption = currentDTO.EnumOptionList[0];
                }
            }
            return currentDTO;
        }
    }
}
