using System;
using System.Collections.Generic;
using System.Text;
using ElasticBooks.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace ElasticBooks.Infrastructure.Persistence.Configurations;

public sealed class BookFileConfiguration : IEntityTypeConfiguration<BookFile>
{
    public void Configure(EntityTypeBuilder<BookFile> builder) 
    {
        builder.ToTable("BookFiles");
        builder.HasKey(file => file.Id);
        builder.Property(file => file.Id)
            .ValueGeneratedNever();
        builder.Property(file => file.Format)
            .HasConversion<string>()
            .HasMaxLength(10)
            .IsRequired();
        builder.Property(file => file.OriginalFileName)
            .IsRequired()
            .HasMaxLength(225);
        builder.Property(file => file.StorageKey)
            .IsRequired()
            .HasMaxLength(500);
        builder.HasIndex(file => file.StorageKey)
            .IsUnique();
        builder.Property(file => file.FileSizeInBytes)
            .IsRequired();
        builder.Property(file => file.UploadedAt)
            .IsRequired();
    }
}
