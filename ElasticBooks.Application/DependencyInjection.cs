using System;
using System.Collections.Generic;
using System.Text;
using ElasticBooks.Application.Books;
using Microsoft.Extensions.DependencyInjection;

namespace ElasticBooks.Application
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddApplication(this IServiceCollection services) 
        {
            services.AddScoped<IBookService, BookService>();
            return services;
        }
    }
}
