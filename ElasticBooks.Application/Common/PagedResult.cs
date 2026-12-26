using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Common
{
    public sealed record PagedResult<T>(IReadOnlyList<T> Items, int Page, int PageSize, long TotalCount);
}
