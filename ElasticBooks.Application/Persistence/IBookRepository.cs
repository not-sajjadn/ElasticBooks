using ElasticBooks.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Persistence
{
    public interface IBookRepository
    {
        Task AddAsync(Book book, CancellationToken ct);
        Task<Book?> GetByIdAsync(Guid id, CancellationToken ct);
        Task<IReadOnlyList<Book>> GetAllAsync(CancellationToken ct);
        void Remove(Book book);
    }
}
