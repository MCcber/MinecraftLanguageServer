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
            // 紧凑输出：缩进会让体积翻倍，白白增加序列化和管道传输的开销
            WriteIndented = false
        };
        // 同时在解析的文档数上限：再多只会排队抢 CPU，内存反而翻倍
        private static readonly SemaphoreSlim RequestSlots = new(Math.Clamp(Environment.ProcessorCount, 4, 8));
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
                        await HandleConnection(connection);
                    }
                    catch (EndOfStreamException)
                    {
                        // 客户端中途断开：不是错误，安静收尾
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

        /// <summary>
        /// 一条连接可以连续承载多个请求：连接池复用同一根管道，省掉每个文档重新建连的开销。
        /// 客户端断开（读到 EOF）即结束本连接的处理任务。
        /// </summary>
        private async Task HandleConnection(NamedPipeServerStream stream)
        {
            byte[] lengthBuf = new byte[4];
            while (true)
            {
                // 空闲等待下一帧不设超时：连接池会长期占着连接。客户端进程退出时这里读到 EOF，安静结束
                int read = await stream.ReadAsync(lengthBuf.AsMemory(0, 4));
                if (read == 0)
                {
                    return;
                }

                // 收到请求后用一个覆盖读完、解析、回写的单请求预算，防止半截帧/卡死的请求把连接永远占住
                using CancellationTokenSource timeout = new(TimeSpan.FromSeconds(60));
                while (read < 4)
                {
                    int next = await stream.ReadAsync(lengthBuf.AsMemory(read, 4 - read), timeout.Token);
                    if (next == 0)
                    {
                        throw new EndOfStreamException("帧头不完整连接就断开了");
                    }
                    read += next;
                }

                int pathLength = BitConverter.ToInt32(lengthBuf, 0);
                if (pathLength <= 0 || pathLength > 64 * 1024 * 1024)
                {
                    throw new InvalidDataException("帧长度非法：" + pathLength);
                }

                byte[] pathBuf = new byte[pathLength];
                await stream.ReadExactlyAsync(pathBuf, timeout.Token);
                string contentData = Encoding.UTF8.GetString(pathBuf).TrimEnd('\0');

                // 帧最前面可选一行模式前缀："index\n" 只要类型索引；不带前缀的旧客户端按完整模式处理
                bool indexOnly = false;
                int newline = contentData.IndexOf('\n');
                int plus = contentData.IndexOf('+');
                if (newline > 0 && (plus < 0 || newline < plus))
                {
                    indexOnly = contentData.AsSpan(0, newline).SequenceEqual("index");
                    contentData = contentData.Substring(newline + 1);
                }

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

                string json;
                await RequestSlots.WaitAsync(timeout.Token);
                try
                {
                    json = Service(content, basePath, isFile ? filePath : "", indexOnly);
                }
                finally
                {
                    RequestSlots.Release();
                }

                byte[] jsonBytes = Encoding.UTF8.GetBytes(json);
                byte[] lengthBytes = BitConverter.GetBytes(jsonBytes.Length);
                await stream.WriteAsync(lengthBytes, timeout.Token);
                await stream.WriteAsync(jsonBytes, timeout.Token);
                // 写完必须 Flush，否则响应可能留在缓冲区里，客户端只能等到超时
                await stream.FlushAsync(timeout.Token);
            }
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

        private string Service(string fileData, string basePath, string filePath = "", bool indexOnly = false)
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
            //字段里内联声明的具名结构体也随文档返回：它们能被文档内的 use 引用到，客户端需要能寻址
            Dictionary<string, MetaType> namedStructMap = CollectNamedStructs(metaTypes);
            // index 模式只需要类型索引（UsePathList + TypeDefList），跳过整套 UI 模板 DTO 构建
            if (!indexOnly)
            {
                //去重只在本次请求内生效：同一个文档可能被反复请求（客户端重启、重载），跨请求去重会让后续请求返回空文档
                HashSet<string> processedKeys = [];
                for (int i = 0; i < metaTypes.Count; i++)
                {
                    string name = "";
                    if (!string.IsNullOrEmpty(metaTypes[i].Name) && metaTypes[i].Name?.Length > 0)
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