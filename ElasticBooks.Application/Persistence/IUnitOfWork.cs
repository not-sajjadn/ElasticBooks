using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Persistence
{
    public interface IUnitOfWork
    {
        Task<int> SaveChangesAsync(CancellationToken ct);
    }
}
