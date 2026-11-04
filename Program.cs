using MinecraftLanguageServer.Service;
using System.Diagnostics;
using System.Threading;

namespace MinecraftLanguageServer
{
    public class Program
    {
        public static void Main(string[] args)
        {
            AppDomain.CurrentDomain.UnhandledException += CurrentDomain_UnhandledException;

            _ = new MCDocumentBuildService();
            _ = new MCFunctionIntellisenseService();
            StartParentWatchdog(args);

            // 不能等 Console.ReadKey()：宿主（CBHK 是 WinExe）拉起本进程时没有控制台，
            // ReadKey 会直接抛 InvalidOperationException 让服务秒退。这里改成无限等待。
            Thread.Sleep(Timeout.Infinite);
        }

        /// <summary>
        /// 宿主退出就跟着退出。没有这道看护时，应用被强杀/崩溃会留下孤儿服务器一直占着管道，
        /// 下次 redeploy 后应用连上的还是旧实例（"改了服务器却还是旧结果"就是这么来的）。
        /// 只有宿主显式传 --parent 才启用，手工启动的服务器行为不变。
        /// </summary>
        private static void StartParentWatchdog(string[] args)
        {
            const string prefix = "--parent=";
            string? argument = args?.FirstOrDefault(item => item is not null && item.StartsWith(prefix, StringComparison.Ordinal));
            if (argument is null || !int.TryParse(argument.AsSpan(prefix.Length), out int parentProcessId))
            {
                return;
            }

            Thread watchdog = new(() =>
            {
                while (true)
                {
                    Thread.Sleep(2000);
                    try
                    {
                        using Process parent = Process.GetProcessById(parentProcessId);
                        if (parent.HasExited)
                        {
                            break;
                        }
                    }
                    catch (ArgumentException)
                    {
                        break;
                    }
                }

                Environment.Exit(0);
            })
            {
                IsBackground = true,
                Name = "parent-watchdog"
            };
            watchdog.Start();
        }

        private static void CurrentDomain_UnhandledException(object sender, UnhandledExceptionEventArgs e)
        {
            if (e.ExceptionObject is not Exception exception)
            {
                return;
            }

            try
            {
                Console.WriteLine(exception.Message);
            }
            catch (Exception)
            {
                // 没有控制台时写不出去，忽略
            }
        }
    }
}
