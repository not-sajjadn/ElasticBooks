using ElasticBooks.Application.Common;
using ElasticBooks.Application.Storage;
using Microsoft.Extensions.Configuration;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Infrastructure.Storage;

internal sealed class LocalFileStorage : IFileStorage 
{
    private readonly string _root;

    public LocalFileStorage(IConfiguration configuration) 
    {
        _root = Path.GetFullPath(configuration["Storage:RootPath"] ?? "App_Data/books");
        Directory.CreateDirectory(_root);
    }

    public async Task<string> SaveAsync(Stream content, string extension, CancellationToken ct) 
    {
        var key = $"{Guid.NewGuid():N}{extension}";
        await using var target = new FileStream(GetPath(key), FileMode.CreateNew,FileAccess.Write, FileShare.None, 81920, useAsync: true);
        await content.CopyToAsync(target, ct);
        return key;
    }

    public Task<Stream> OpenReadAsync(string storageKey, CancellationToken ct) 
    {
        var path = GetPath(storageKey);
        if (!File.Exists(path))
            throw new NotFoundException("File not found.");
        Stream stream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read, 81920, useAsync: true);
        return Task.FromResult(stream);
    }

    public Task DeleteAsync(string storageKey, CancellationToken ct) 
    {
        var path = GetPath(storageKey);
        if (File.Exists(path))
            File.Delete(path);
        return Task.CompletedTask;
    }


    private string GetPath(string key) 
    {
        if (key != Path.GetFileName(key))
            throw new ArgumentException("Invalid storage key.", nameof(key));
        return Path.Combine(_root, key);
    }
}

