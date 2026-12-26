using ElasticBooks.Application.Common;
using ElasticBooks.Application.Search;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Books
{
    public interface IBookService
    {
        Task<BookDto> CreateAsync(SaveBookRequest request, CancellationToken ct);
        Task<BookDto> UpdateAsync(Guid id,SaveBookRequest request, CancellationToken ct);
        Task DeleteAsync(Guid id, CancellationToken ct);
        Task<BookDto> GetByIdAsync(Guid id, CancellationToken ct);
        Task<PagedResult<BookSearchDocument>> SearchAsync(BookSearchQuery query, CancellationToken ct);
        Task<BookFileDto> UploadFileAsync(Guid bookId, Stream content, string fileName, long size, CancellationToken ct);
        Task<FileDownload> DownloadFileAsync(Guid id, Guid fileId, CancellationToken ct);
        Task ReIndexAllAsync(CancellationToken ct);
    }
}
