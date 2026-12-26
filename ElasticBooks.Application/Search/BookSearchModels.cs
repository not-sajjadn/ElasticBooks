using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Search;

public sealed record BookSearchDocument(Guid Id, string Title, string? Author, string? Category,
    string? Description, string? ISBN, DateOnly? PublishedOn, IReadOnlyList<string> Formats, DateTimeOffset CreatedAt);

public sealed record BookSearchQuery(string? Text = null, string?
    Author = null, string? Category = null, string? Format = null, int Page = 1, int PageSize = 10);
