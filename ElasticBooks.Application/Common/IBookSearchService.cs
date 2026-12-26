using ElasticBooks.Application.Search;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Common;

public interface IBookSearchService
{
    Task IndexAsync(BookSearchDocument document, CancellationToken ct);
    Task IndexManyAsync(IEnumerable<BookSearchDocument> documents, CancellationToken ct);
    Task DeleteAsync(Guid id, CancellationToken ct);
    Task<PagedResult<BookSearchDocument>> SearchAsync(BookSearchQuery query, CancellationToken ct);
    Task ResetAsync(CancellationToken ct);
}
