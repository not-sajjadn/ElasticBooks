using ElasticBooks.Application.Persistence;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Infrastructure.Persistence
{
    internal sealed class UnitOfWork(ElasticBooksDbContext db) : IUnitOfWork
    {
        public Task<int> SaveChangesAsync(CancellationToken ct) => db.SaveChangesAsync(ct);
    }
}
