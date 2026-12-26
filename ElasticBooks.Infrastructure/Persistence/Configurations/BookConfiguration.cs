using System;
using System.Collections.Generic;
using System.Text;
using ElasticBooks.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace ElasticBooks.Infrastructure.Persistence.Configurations;

public sealed class BookConfiguration : IEntityTypeConfiguration<Book>
{
    public void Configure(EntityTypeBuilder<Book> builder) 
    {
        builder.ToTable("Books");
        builder.HasKey(book => book.Id);
        builder.Property(book => book.Id)
            .ValueGeneratedNever();
        builder.Property(book => book.Title)
            .IsRequired()
            .HasMaxLength(300);
        builder.Property(book => book.Author)
            .HasMaxLength(50);
        builder.Property(book => book.Category)
            .HasConversion<string>();
        builder.Property(book => book.Description)
            .HasMaxLength(4000);
        builder.Property(book => book.ISBN)
            .HasMaxLength(20);
        builder.Property(book => book.PublishedOn);
        builder.Property(book => book.CreatedAt)
            .IsRequired();
        builder.HasMany(book => book.Files)
            .WithOne(file => file.Book)
            .HasForeignKey(file => file.BookId)
            .OnDelete(DeleteBehavior.Cascade);
        builder.Navigation(book => book.Files)
            .UsePropertyAccessMode(PropertyAccessMode.Field);

    }
}
