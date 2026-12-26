using System;
using System.Collections.Generic;
using System.Text;
using ElasticBooks.Domain.Enums;

namespace ElasticBooks.Domain.Entities
{
    public sealed class Book
    {
        public Guid Id { get; private set; }
        public string Title { get; private set; }
        public string? Author { get; private set; }
        public BookCategory? Category { get; private set; }
        public string? Description { get; private set; }
        public string? ISBN { get; private set; }
        public DateOnly? PublishedOn { get; private set; }
        public DateTimeOffset CreatedAt { get; private set; }
        private readonly List<BookFile> _files = [];
        public IReadOnlyCollection<BookFile> Files => _files.AsReadOnly();


        private Book() 
        {
            Title = string.Empty;
        }

        public Book(string title,string? author, BookCategory? category, string? description = null,
            string? isbn = null, DateOnly? publishedOn = null) 
        {
            if (string.IsNullOrWhiteSpace(title)) 
            {
                throw new ArgumentException
                    ("Book title cannot be Empty!",
                      nameof(title));
            }
            Id = Guid.NewGuid();
            Title = title.Trim();
            Author = author;
            Category = category ?? BookCategory.Uncategorized;
            Description = description;
            ISBN = isbn;
            PublishedOn = publishedOn;
            CreatedAt = DateTimeOffset.UtcNow;
        }

        public void UpdateDetails( string title, string? author,BookCategory? category, string? description,
                                string? isbn, DateOnly? publishedOn) 
        {
            if (string.IsNullOrWhiteSpace(title)) 
            {
                throw new ArgumentException(
                    "Book title cannot be Empty.", nameof(title));
            }

            Title = title.Trim();
            Author = author;
            Category = category ?? BookCategory.Uncategorized;
            Description = description;
            ISBN = isbn;
            PublishedOn = publishedOn;
        }

        public BookFile AddBookFile(BookFileFormat format, string originalFileName,
            string storageKey, long fileSizeInBytes)
        {
            var bookFile = new BookFile(this, format, originalFileName,
                storageKey, fileSizeInBytes);

            _files.Add(bookFile);

            return bookFile;
        }

    }
}
