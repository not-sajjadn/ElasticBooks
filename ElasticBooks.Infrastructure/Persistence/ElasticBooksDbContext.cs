using System;
using System.Collections.Generic;
using System.Text;
using ElasticBooks.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace ElasticBooks.Infrastructure.Persistence;

    public class ElasticBooksDbContext : DbContext
    {
        public ElasticBooksDbContext(DbContextOptions<ElasticBooksDbContext> options) 
        : base(options) { }

    public DbSet<Book> Books => Set<Book>();

    public DbSet<BookFile> BookFiles => Set<BookFile>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        modelBuilder.ApplyConfigurationsFromAssembly(typeof(ElasticBooksDbContext).Assembly);
    }

    }

