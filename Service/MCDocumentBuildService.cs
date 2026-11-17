using Antlr4.Runtime;
using MinecraftLanguageModelLibrary.Data;
using MinecraftLanguageServer.Listener;
using MinecraftLanguageServer.Mcdoc;
using MinecraftLanguageServer.Visitor;
using System.IO.Pipes;
using System.Text;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace MinecraftLanguageServer.Service
{
    public partial class MCDocumentBuildService
    {
        #region Field
        private readonly JsonSerializerOptions jsonSerializerOptions = new()
        {
            // 写入时忽略 null 字段
            DefaultIgnoreCondition = JsonIgnoreCondition.WhenWritingNull,
            // 如果 DTO 属性名和 JSON 大小写不一致，也顺便放行
            PropertyNameCaseInsensitive = true,
            //写入时格式化
            WriteIndented = true
        };
        private Task ReciveTask;
        #endregion

        #region Method
        public MCDocumentBuildService()
        {
            ReciveTask = Task.Run(async () =>
            {
                ReceiveClient();
            });
        }

        /// <summary>
        /// 接收数据
        /// </summary>
        private const string DocumentPipeName = "MCDocumentLanguageServerPipe";
        private static readonly object LogGate = new();

        private async void ReceiveClient()
        {
            while (true)
            {
                NamedPipeServerStream? listener = null;
                try
                {
                    listener = new NamedPipeServerStream(
                        DocumentPipeName,
                        PipeDirection.InOut,
                        NamedPipeServerStream.MaxAllowedServerInstances,
                        PipeTransmissionMode.Byte,
                        PipeOptions.Asynchronous);
                    await listener.WaitForConnectionAsync();
                }
                catch (Exception error)
                {
                    // 监听器建不出来 / 等待被中断：退避后重建，绝不能让接收循环静默死掉
                    Log("等待连接失败：" + error.Message);
                    listener?.Dispose();
                    await Task.Delay(200);
                    continue;
                }

                NamedPipeServerStream connection = listener;
                _ = Task.Run(async () =>
                {
                    try
                    {
                        await HandleRequest(connection);
                    }
                    catch (Exception error)
                    {
                        Log("客户端处理异常：" + error.Message);
                    }
                    finally
                    {
                        connection.Dispose();
                    }
                });
            }
        }

        private async Task HandleRequest(NamedPipeServerStream stream)
        {
            // 客户端中途死掉时不能把这条连接永远占着
            using CancellationTokenSource timeout = new(TimeSpan.FromSeconds(30));
            byte[] lengthBuf = new byte[4];
            await stream.ReadExactlyAsync(lengthBuf, timeout.Token);
            int pathLength = BitConverter.ToInt32(lengthBuf, 0);
            if (pathLength <= 0 || pathLength > 64 * 1024 * 1024)
            {
                throw new InvalidDataException("帧长度非法：" + pathLength);
            }

            byte[] pathBuf = new byte[pathLength];
            await stream.ReadExactlyAsync(pathBuf, timeout.Token);
            string contentData = Encoding.UTF8.GetString(pathBuf).TrimEnd('\0');
            // 只按第一个 '+' 切：文档内容里可能带 '+'，Split('+') 会把后面的段吞掉
            int split = contentData.IndexOf('+');
            if (split <= 0)
            {
                throw new InvalidDataException("帧格式应为 <文档路径>+<文件或内容>");
            }

            string basePath = contentData.Substring(0, split);
            string filePath = contentData.Substring(split + 1);
            bool isFile = File.Exists(filePath);
            string content = isFile ? File.ReadAllText(filePath) : filePath;
            string json = await Service(content, basePath, isFile ? filePath : "");

            byte[] jsonBytes = Encoding.UTF8.GetBytes(json);
            byte[] lengthBytes = BitConverter.GetBytes(jsonBytes.Length);
            await stream.WriteAsync(lengthBytes, timeout.Token);
            await stream.WriteAsync(jsonBytes, timeout.Token);
        }

        /// <summary>
        /// 单个类型建 DTO 失败不许拖垮整份文档：跳过它并记日志，其余类型照常返回。
        /// 空成员表的开放枚举曾在这里抛 ArgumentOutOfRangeException，整份 attribute 文档因此丢失。
        /// </summary>
        private static MetaTypeEditorFieldDTO? TryBuildDTO(MetaType type, string name)
        {
            try
            {
                return MetaTypeDataViewModelGenerator.StartBuildDTO(type, name);
            }
            catch (Exception error)
            {
                Log("类型 DTO 构建失败：" + name + "：" + error.GetType().Name + "：" + error.Message);
                return null;
            }
        }

        private static void Log(string message)
        {
            try
            {
                string directory = Path.Combine(AppContext.BaseDirectory, "logs");
                Directory.CreateDirectory(directory);
                lock (LogGate)
                {
                    File.AppendAllText(
                        Path.Combine(directory, "mcdoc-server-" + DateTime.Now.ToString("yyyyMMdd") + ".log"),
                        DateTime.Now.ToString("HH:mm:ss ") + message + Environment.NewLine);
                }
            }
            catch (Exception)
            {
                // 记日志失败不影响服务
            }
        }

        private async Task<string> Service(string fileData,string basePath,string filePath = "")
        {
            AntlrInputStream mcdocInputStream = new(fileData);
            mcdocLexer? mcdocLexer = new(mcdocInputStream);
            CommonTokenStream mcdocTokenStream = new(mcdocLexer);
            mcdocParser parser = new(mcdocTokenStream);

            if (filePath.Length > 0)
            {
                parser.RemoveErrorListeners();
                parser.AddErrorListener(new FileErrorListener(filePath));
            }
            var context = parser.file();

            var visitor = new MCDocumentMetaVisitor();
            List<MetaType> metaTypes = (List<MetaType>)visitor.Visit(context);
            List<MetaTypeEditorFieldDTO> metaTypeEditorList = [];
            //去重只在本次请求内生效：同一个文档可能被反复请求（客户端重启、重载），跨请求去重会让后续请求返回空文档
            HashSet<string> processedKeys = [];
            for (int i = 0; i < metaTypes.Count; i++)
            {
                string name = "";
                if(!string.IsNullOrEmpty(metaTypes[i].Name) && metaTypes[i].Name?.Length > 0)
                {
                    name = metaTypes[i].Name!;
                }
                else if (!string.IsNullOrWhiteSpace(metaTypes[i].MetaTypeName) && metaTypes[i].MetaTypeName?.Length > 0)
                {
                    name = metaTypes[i].MetaTypeName!;
                }

                if (!processedKeys.Add(basePath + "::" + name))
                {
                    continue;
                }

                MetaTypeEditorFieldDTO? result = TryBuildDTO(metaTypes[i], name);
                if (result is null)
                {
                    continue;
                }
                metaTypeEditorList.Add(result);
            }
            //字段里内联声明的具名结构体也随文档返回：它们能被文档内的 use 引用到，客户端需要能寻址
            Dictionary<string, MetaType> namedStructMap = CollectNamedStructs(metaTypes);
            foreach (var namedStruct in namedStructMap)
            {
                if (!processedKeys.Add($"{basePath}::{namedStruct.Key}"))
                {
                    continue;
                }
                MetaTypeEditorFieldDTO? namedStructDTO = TryBuildDTO(namedStruct.Value, namedStruct.Key);
                if (namedStructDTO is null)
                {
                    continue;
                }
                //声明所在字段的版本门控属于那个字段，不属于类型本身；否则别处引用该类型会被误判为不可见
                namedStructDTO.FeatureMap?.Remove("since");
                namedStructDTO.FeatureMap?.Remove("until");
                metaTypeEditorList.Add(namedStructDTO);
            }

            MCDocumentFile mcDocumentFile = new()
            {
                UsePathList = visitor.UsePathList,
                RootList = metaTypeEditorList,
                // 新求值管线的输入：未经 DTO 模板改写的原始类型图
                TypeDefList = McdocTypeExporter.CollectTypeDefs(metaTypes, namedStructMap)
            };

            // 序列化
            string json = JsonSerializer.Serialize(mcDocumentFile, jsonSerializerOptions);
            return json;
        }

        /// <summary>
        /// 收集文档里内联声明的具名结构体（如字段里声明的结构体），键为类型名。
        /// </summary>
        private static Dictionary<string, MetaType> CollectNamedStructs(IEnumerable<MetaType> metaTypes)
            => McdocTypeExporter.CollectNamedStructs(metaTypes);

        private static Dictionary<string, MetaType> CollectNamedStructsLegacy(IEnumerable<MetaType> metaTypes)
        {
            Dictionary<string, MetaType> namedStructMap = [];
            HashSet<MetaType> visited = [];

            void Walk(IEnumerable<MetaType> types)
            {
                foreach (MetaType meta in types ?? [])
                {
                    if (meta is null || !visited.Add(meta))
                    {
                        continue;
                    }
                    if (meta.Kind is MetaTypeKind.Struct && !string.IsNullOrEmpty(meta.Name))
                    {
                        namedStructMap.TryAdd(meta.Name!, meta);
                    }
                    Walk(meta.FieldList?.Select(field => field.Type) ?? []);
                    Walk([meta.ElementType, meta.BaseType]);
                    Walk(meta.TypeArgumentList ?? []);
                    Walk(meta.UnionOptionList ?? []);
                    Walk(meta.TupleElementTypeList ?? []);
                    Walk(meta.DispatcherCaseList ?? []);
                }
            }

            Walk(metaTypes);
            return namedStructMap;
        }
        #endregion
    }
}