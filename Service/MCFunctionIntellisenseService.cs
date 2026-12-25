using MinecraftLanguageServer.Completion;
using System.IO.Pipes;
using System.Text;
using System.Text.Json;

namespace MinecraftLanguageServer.Service
{
    public sealed class MCFunctionIntellisenseService
    {
        private const string PipeName = "MCFunctionLanguageServerPipe";
        private readonly JsonSerializerOptions jsonOptions = McFunctionCompletionJson.Options;
        private Task listenTask = Task.CompletedTask;

        public MCFunctionIntellisenseService()
        {
            listenTask = Task.Run(ListenLoopAsync);
        }

        private async Task ListenLoopAsync()
        {
            while (true)
            {
                NamedPipeServerStream? listener = null;
                try
                {
                    listener = new NamedPipeServerStream(
                        PipeName,
                        PipeDirection.InOut,
                        NamedPipeServerStream.MaxAllowedServerInstances,
                        PipeTransmissionMode.Byte,
                        PipeOptions.Asynchronous);
                    await listener.WaitForConnectionAsync();
                }
                catch (Exception error)
                {
                    Console.Error.WriteLine("MCFunction 管道等待连接失败：" + error.Message);
                    listener?.Dispose();
                    await Task.Delay(200);
                    continue;
                }

                NamedPipeServerStream connection = listener;
                _ = Task.Run(async () =>
                {
                    try
                    {
                        await HandleConnectionAsync(connection);
                    }
                    catch (EndOfStreamException)
                    {
                    }
                    catch (IOException)
                    {
                    }
                    catch (Exception error)
                    {
                        Console.Error.WriteLine("MCFunction 客户端处理异常：" + error.Message);
                    }
                    finally
                    {
                        connection.Dispose();
                    }
                });
            }
        }

        private async Task HandleConnectionAsync(NamedPipeServerStream stream)
        {
            while (true)
            {
                byte[]? frame = await FramedPipeIO.ReadFrameAsync(stream, CancellationToken.None);
                if (frame == null)
                {
                    return;
                }

                McFunctionCompletionResponse response;
                try
                {
                    string json = Encoding.UTF8.GetString(frame);
                    McFunctionCompletionRequest? request = JsonSerializer.Deserialize<McFunctionCompletionRequest>(json, jsonOptions);
                    if (request == null)
                    {
                        response = new McFunctionCompletionResponse
                        {
                            Status = McFunctionCompletionStatus.Error,
                            Message = "请求内容为空"
                        };
                    }
                    else
                    {
                        string prefix = request.Prefix ?? string.Empty;
                        string? version = request.Version;
                        response = await Task.Run(() => McFunctionCompletionAnalyzer.Analyze(prefix, version));
                    }
                }
                catch (JsonException error)
                {
                    response = new McFunctionCompletionResponse
                    {
                        Status = McFunctionCompletionStatus.Error,
                        Message = "请求 JSON 无效：" + error.Message
                    };
                }
                catch (Exception error)
                {
                    response = new McFunctionCompletionResponse
                    {
                        Status = McFunctionCompletionStatus.Error,
                        Message = error.Message
                    };
                }

                byte[] payload = JsonSerializer.SerializeToUtf8Bytes(response, jsonOptions);
                await FramedPipeIO.WriteFrameAsync(stream, payload, CancellationToken.None);
            }
        }
    }
}
