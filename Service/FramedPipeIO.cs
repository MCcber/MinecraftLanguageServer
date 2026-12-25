using System.Buffers.Binary;

namespace MinecraftLanguageServer.Service
{
    public static class FramedPipeIO
    {
        public const int MaxFrameLength = 1024 * 1024;

        public static async Task<byte[]?> ReadFrameAsync(Stream stream, CancellationToken cancellationToken)
        {
            byte[] header = new byte[4];
            int first = await stream.ReadAsync(header.AsMemory(0, 1), cancellationToken);
            if (first == 0)
            {
                return null;
            }
            await stream.ReadExactlyAsync(header.AsMemory(1, 3), cancellationToken);
            int length = BinaryPrimitives.ReadInt32LittleEndian(header);
            if (length < 0 || length > MaxFrameLength)
            {
                throw new InvalidDataException("帧长度非法：" + length);
            }
            byte[] payload = new byte[length];
            if (length > 0)
            {
                await stream.ReadExactlyAsync(payload, cancellationToken);
            }
            return payload;
        }

        public static async Task WriteFrameAsync(Stream stream, byte[] payload, CancellationToken cancellationToken)
        {
            byte[] header = new byte[4];
            BinaryPrimitives.WriteInt32LittleEndian(header, payload.Length);
            await stream.WriteAsync(header, cancellationToken);
            await stream.WriteAsync(payload, cancellationToken);
            await stream.FlushAsync(cancellationToken);
        }
    }
}
