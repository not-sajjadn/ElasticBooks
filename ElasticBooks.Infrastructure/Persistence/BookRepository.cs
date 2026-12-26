using ElasticBooks.Application.Persistence;
using ElasticBooks.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Infrastructure.Persistence
{
    internal sealed class BookRepository(ElasticBooksDbContext db) : IBookRepository
    {
        public async Task AddAsync(Book book, CancellationToken ct) 
            => await db.Books.AddAsync(book, ct);

        public Task<Book?> GetByIdAsync(Guid id, CancellationToken ct)
            => db.Books.Include(b => b.Files).FirstOrDefaultAsync(b => b.Id == id, ct);

        public async Task<IReadOnlyList<Book>> GetAllAsync(CancellationToken ct)
            => await db.Books.Include(b => b.Files).AsNoTracking().ToListAsync(ct);

        public void Remove(Book book) => db.Books.Remove(book);
    }
}
