using Elastic.Clients.Elasticsearch;
using ElasticBooks.Application.Common;
using ElasticBooks.Application.Search;
using ElasticBooks.Application.Persistence;
using ElasticBooks.Application.Storage;
using ElasticBooks.Infrastructure.Persistence;
using ElasticBooks.Infrastructure.Search;
using ElasticBooks.Infrastructure.Storage;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Infrastructure
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddInfrastructure(
            this IServiceCollection services, IConfiguration configuration)
        {
            var connectionString = configuration.GetConnectionString("Postgres")
                ?? throw new InvalidOperationException("Connection string 'postgres' isnt configured.");

            var elasticUrl = configuration["Elasticsearch:Url"]
                ?? throw new InvalidOperationException("Elasticsearch:Url is not configured.");

            services.AddDbContext<ElasticBooksDbContext>(options => options.UseNpgsql(connectionString));
            services.AddScoped<IBookRepository, BookRepository>();
            services.AddScoped<IUnitOfWork, UnitOfWork>();
            var indexName = configuration["Elasticsearch:IndexName"] ?? "books";
            var elasticSettings = new ElasticsearchClientSettings(new Uri(elasticUrl))
                .DefaultIndex(indexName);
            services.AddSingleton(new ElasticsearchClient(elasticSettings));
            services.AddSingleton<IBookSearchService, BookSearchService>();
            services.AddSingleton<IFileStorage, LocalFileStorage>();
            return services;
        }
    }
}
