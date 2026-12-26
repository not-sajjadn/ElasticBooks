using ElasticBooks.Domain.Enums;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Books
{
    public sealed record SaveBookRequest(string Title, string? Author,
        BookCategory? Category, string? Description, string? ISBN, DateOnly? PublishedOn);

    public sealed record BookFileDto(Guid Id, string Format, string OriginalFileName,
        long FileSizeInBytes, DateTimeOffset UploadedAt);

    public sealed record BookDto(Guid Id, string Title, string? Author, string? Category, string? Description,
        string? ISBN, DateOnly? PublishedOn, DateTimeOffset CreatedAt, IReadOnlyList<BookFileDto> Files);

    public sealed record FileDownload(Stream Content, string FileName, string ContentType);
}
