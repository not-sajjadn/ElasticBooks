using Elastic.Clients.Elasticsearch;
using Elastic.Clients.Elasticsearch.QueryDsl;
using ElasticBooks.Application.Common;
using ElasticBooks.Application.Search;
using Microsoft.Extensions.Configuration;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Infrastructure.Search
{
    internal sealed class BookSearchService : IBookSearchService
    {
        private readonly ElasticsearchClient _client;
        private readonly string _index;
        private readonly SemaphoreSlim _initLock = new(1, 1);
        private bool _indexReady;

        public BookSearchService(ElasticsearchClient client, IConfiguration configuration) 
        {
            _client = client;
            _index = configuration["Elasticsearch:IndexName"] ?? "books";
        }

        public async Task IndexAsync(BookSearchDocument document, CancellationToken ct) 
        {
            await EnsureIndexAsync(ct);

            var response = await _client.IndexAsync(document, i => i.Index(_index).Id(document.Id.ToString()).Refresh(Refresh.WaitFor), ct);

            ThrowIfInvalid(response.IsValidResponse, response.DebugInformation);
        }

        public async Task IndexManyAsync(IEnumerable<BookSearchDocument> documents, CancellationToken ct) 
        {
            await EnsureIndexAsync(ct);

            var list = documents.ToList();
            if (list.Count == 0) return;

            var response = await _client.BulkAsync(b => b
                .Index(_index)
                .IndexMany(list, (op, doc) => op.Id(doc.Id.ToString()))
                .Refresh(Refresh.WaitFor), ct);

            ThrowIfInvalid(response.IsValidResponse && !response.Errors, response.DebugInformation);
        }

        public async Task DeleteAsync(Guid id, CancellationToken ct) 
        {
            await EnsureIndexAsync(ct);

            var response = await _client.DeleteAsync(_index, id.ToString(), d => d.Refresh(Refresh.WaitFor), ct);

            var notFound = response.ApiCallDetails.HttpStatusCode == 404;
            ThrowIfInvalid(response.IsValidResponse || notFound, response.DebugInformation);
        }

        public async Task<PagedResult<BookSearchDocument>> SearchAsync(BookSearchQuery query, CancellationToken ct) 
        {
            await EnsureIndexAsync(ct);

            var must = new List<Action<QueryDescriptor<BookSearchDocument>>>();
            var filters = new List<Action<QueryDescriptor<BookSearchDocument>>>();

            if (!string.IsNullOrWhiteSpace(query.Text))
            {
                var text = query.Text.Trim();
                must.Add(q => q.Bool(b => b.MinimumShouldMatch(1).Should(
                    s => s.Match(m => m.Field(d => d.Title).Query(text).Boost(3f)),
                    s => s.Match(m => m.Field(d => d.Author).Query(text).Boost(2f)),
                    s => s.Match(m => m.Field(d => d.ISBN).Query(text)),
                    s => s.Match(m => m.Field(d => d.Description).Query(text)))));
            }
            if (!string.IsNullOrWhiteSpace(query.Author))
            {
                var author = query.Author.Trim();
                filters.Add(q => q.Match(m => m.Field(d => d.Author).Query(author).Operator(Operator.And)));
            }
            if (!string.IsNullOrWhiteSpace(query.Category))
            {
                var category = query.Category.Trim();
                filters.Add(q => q.Term(t => t.Field(d => d.Category).Value(category).CaseInsensitive(true)));
            }
            if (!string.IsNullOrWhiteSpace(query.Format))
               filters.Add(q => q.Term(t => t.Field(d => d.Formats).Value(query.Format.Trim().ToUpperInvariant())));

            var from = (query.Page - 1) * query.PageSize;
            var response = await _client.SearchAsync<BookSearchDocument>(s => s.Index(_index).From(from).Size(query.PageSize)
              .Query(q => q.Bool(b => b.Must(must.ToArray()).Filter(filters.ToArray()))), ct);

            ThrowIfInvalid(response.IsValidResponse, response.DebugInformation);

            return new PagedResult<BookSearchDocument>(
                response.Documents.ToList(), query.Page, query.PageSize, response.Total);
            
        }

        public async Task ResetAsync(CancellationToken ct)
        {
            await _initLock.WaitAsync(ct);
            try
            {
                var response = await _client.Indices.DeleteAsync(_index, ct);
                var notFound = response.ApiCallDetails.HttpStatusCode == 404;
                ThrowIfInvalid(response.IsValidResponse || notFound, response.DebugInformation);
                _indexReady = false;
            }
            finally 
            {
                _initLock.Release();
            }
        }

        private async Task EnsureIndexAsync(CancellationToken ct) 
        {
            if (_indexReady) return;

            await _initLock.WaitAsync(ct);
            try
            {
                if (_indexReady) return;
                var exists = await _client.Indices.ExistsAsync(_index, ct);
                if (!exists.Exists)
                {
                    var created = await _client.Indices.CreateAsync<BookSearchDocument>(_index, c => c
                    .Mappings(m => m.Properties(p => p
                    .Keyword(d => d.Id)
                    .Text(d => d.Title)
                    .Text(d => d.Author)
                    .Text(d => d.Description)
                    .Text(d => d.ISBN)
                    .Keyword(d => d.Category)
                    .Keyword(d => d.Formats)
                    .Date(d => d.PublishedOn)
                    .Date(d => d.CreatedAt))), ct);

                    ThrowIfInvalid(created.IsValidResponse, created.DebugInformation);

                }
                _indexReady = true;
            }
            finally 
            {
                _initLock.Release();
            }
        }

        private static void ThrowIfInvalid(bool ok, string debugInformation) 
        {
            if (!ok)
                throw new InvalidOperationException($"Elasticsearch request failed: {debugInformation}");
        }

    }
}
