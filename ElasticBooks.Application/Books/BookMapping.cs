using ElasticBooks.Application.Search;
using ElasticBooks.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Books
{
    internal static class BookMapping
    {
        public static BookFileDto ToDto(this BookFile f) => 
            new(f.Id, f.Format.ToString(), f.OriginalFileName, f.FileSizeInBytes, f.UploadedAt);

        public static BookDto ToDto(this Book b) =>
            new(b.Id, b.Title, b.Author, b.Category.ToString(), b.Description, b.ISBN,
                b.PublishedOn, b.CreatedAt, b.Files.Select(f => f.ToDto()).ToList());

        public static BookSearchDocument ToSearchDocument(this Book b) => new(b.Id, b.Title, b.Author, b.Category.ToString(), b.Description, b.ISBN,
                b.PublishedOn, b.Files.Select(f => f.Format.ToString()).Distinct().ToList(), b.CreatedAt);

    }
}
