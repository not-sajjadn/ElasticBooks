using ElasticBooks.Application.Common;
using ElasticBooks.Application.Persistence;
using ElasticBooks.Application.Search;
using ElasticBooks.Application.Storage;
using ElasticBooks.Domain.Entities;
using ElasticBooks.Domain.Enums;
using Microsoft.Extensions.Logging;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Books;

internal sealed class BookService(IBookRepository books,
    IUnitOfWork unitOfWork, IBookSearchService search, IFileStorage storage, ILogger<BookService> logger) : IBookService
{
    public async Task<BookDto> CreateAsync(SaveBookRequest request, CancellationToken ct) 
    {
        Validate(request);
        var book = new Book(request.Title, request.Author, request.Category, request.Description, request.ISBN, request.PublishedOn);

        await books.AddAsync(book, ct);
        await unitOfWork.SaveChangesAsync(ct);
        await TryIndexAsync(book, ct);

        return book.ToDto();
    }

    public async Task<BookDto> UpdateAsync(Guid id, SaveBookRequest request, CancellationToken ct) 
    {
        Validate(request);
        var book = await GetBookOrThrowAsync(id, ct);
        book.UpdateDetails(request.Title, request.Author, request.Category, request.Description, request.ISBN, request.PublishedOn);

        await unitOfWork.SaveChangesAsync(ct);
        await TryIndexAsync(book, ct);

        return book.ToDto();
    }

    public async Task DeleteAsync(Guid id, CancellationToken ct) 
    {
        var book = await books.GetByIdAsync(id, ct);
        if (book is null) 
        {
            await TryRemoveFromIndexAsync(id, ct);
            return;
        }
        var storageKeys = book.Files.Select(f => f.StorageKey).ToList();
        books.Remove(book);
        await unitOfWork.SaveChangesAsync(ct);
        await TryRemoveFromIndexAsync(id, ct);
        foreach (var key in storageKeys) 
        {
            await storage.DeleteAsync(key, ct);
        }

    }

    public async Task<BookDto> GetByIdAsync(Guid id, CancellationToken ct) => (await GetBookOrThrowAsync(id, ct)).ToDto();

    public Task<PagedResult<BookSearchDocument>> SearchAsync(BookSearchQuery query, CancellationToken ct) 
    {
        var safeQuery = query with 
        { Page = Math.Max(1, query.Page),PageSize = Math.Clamp(query.PageSize, 1, 50) };
        return search.SearchAsync(safeQuery, ct);
    }

    public async Task<BookFileDto> UploadFileAsync(Guid bookId, Stream content, string fileName, long size, CancellationToken ct) 
    {
        var extension = Path.GetExtension(fileName).ToLowerInvariant();
        var format = extension switch
        {
            ".pdf" => BookFileFormat.PDF,
            ".epub" => BookFileFormat.EPUB,
            _ => throw new ValidationException("Only PDF and EPUB file Formats are allowed.")
        };
        if (size <= 0)
            throw new ValidationException("The file is empty.");
        if (Path.GetFileName(fileName).Length > 225)
            throw new ValidationException("File name cannot be longer than 225 characters.");
        var book = await GetBookOrThrowAsync(bookId, ct);
        var storageKey = await storage.SaveAsync(content, extension, ct);
        BookFile file;
        try
        {
            file = book.AddBookFile(format, Path.GetFileName(fileName), storageKey, size);
            await unitOfWork.SaveChangesAsync(ct);
        }
        catch { await storage.DeleteAsync(storageKey, ct); throw; }
        await TryIndexAsync(book, ct);
        return file.ToDto();
    }

    public async Task<FileDownload> DownloadFileAsync(Guid bookId, Guid fileId, CancellationToken ct) 
    {
        var book = await GetBookOrThrowAsync(bookId, ct);
        var file = book.Files.FirstOrDefault(f => f.Id == fileId)
            ?? throw new NotFoundException("File not found.");
        var stream = await storage.OpenReadAsync(file.StorageKey, ct);
        var contentType = file.Format == BookFileFormat.PDF
            ? "application/pdf"
            : "application/epub+zip";
        return new FileDownload(stream, file.OriginalFileName, contentType);
    }

    public async Task ReIndexAllAsync(CancellationToken ct) 
    {
        var all = await books.GetAllAsync(ct);
        await search.ResetAsync(ct);
        await search.IndexManyAsync(all.Select(b => b.ToSearchDocument()), ct);
    }


    private async Task<Book> GetBookOrThrowAsync(Guid id, CancellationToken ct)
        => await books.GetByIdAsync(id, ct)
        ?? throw new NotFoundException($"Book {id} was not found.");

    private static void Validate(SaveBookRequest r)
    {
        if (string.IsNullOrWhiteSpace(r.Title))
            throw new ValidationException("Title is required");
        if (r.Title.Trim().Length > 300)
            throw new ValidationException("Title cannot be longer than 300 characters.");
        if (r.Author?.Length > 50)
            throw new ValidationException("Author cannot be longer than 50 characters.");
        if (r.Description?.Length > 4000)
            throw new ValidationException("Description cannot be longer than 4000 characters.");
        if (r.ISBN?.Length > 20)
            throw new ValidationException("ISBN cannot be longer than 20 characters.");
        if (r.Category is { } category && !Enum.IsDefined(category))
            throw new ValidationException("Category is not valid.");
    }

    private async Task TryIndexAsync(Book book, CancellationToken ct)
    {
        try
        {
            await search.IndexAsync(book.ToSearchDocument(), ct);
        }
        catch (Exception ex) when (ex is not OperationCanceledException)
        {
            logger.LogError(ex, "Could not index book {BookId}", book.Id);
        }
    }

    private async Task TryRemoveFromIndexAsync(Guid id, CancellationToken ct)
    {
        try
        {
            await search.DeleteAsync(id, ct);
        }
        catch (Exception ex) when (ex is not OperationCanceledException)
        {
            logger.LogError(ex, "Could not remove book {BookId} from the index", id);
        }
    }

}

