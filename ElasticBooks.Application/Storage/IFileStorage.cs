using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Storage
{
    public interface IFileStorage
    {
        Task<string> SaveAsync(Stream content, string extension, CancellationToken ct);
        Task<Stream> OpenReadAsync(string storageKey, CancellationToken ct);
        Task DeleteAsync(string storageKey, CancellationToken ct);
    }
}
