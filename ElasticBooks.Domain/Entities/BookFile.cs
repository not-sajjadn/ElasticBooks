using System;
using System.Collections.Generic;
using System.Text;
using ElasticBooks.Domain.Enums;

namespace ElasticBooks.Domain.Entities
{
    public sealed class BookFile
    {
        public Guid Id { get; private set; }
        public Guid BookId { get; private set; }
        public BookFileFormat Format { get; private set; }
        public string OriginalFileName { get; private set; }
        public string StorageKey { get; private set; }
        public long FileSizeInBytes { get; private set; }
        public DateTimeOffset UploadedAt { get; private set; }
        public Book Book { get; private set; } = null!;

        private BookFile() 
        {
            OriginalFileName = string.Empty;
            StorageKey = string.Empty;
        }

        internal BookFile(Book book, BookFileFormat format,
            string originalFileName, string storageKey, long fileSizeInbytes) 
        {
            ArgumentNullException.ThrowIfNull(book);

            if (!Enum.IsDefined(format)) 
            {
                throw new ArgumentOutOfRangeException(nameof(format));
            }
            if (string.IsNullOrWhiteSpace(originalFileName)) 
            {
                throw new ArgumentException("Original fileName cannot be empty.",
                    nameof(originalFileName));
            }
            if (string.IsNullOrWhiteSpace(storageKey)) 
            {
                throw new ArgumentException("StorageKey cannot be empty",
                    nameof(storageKey));
            }
            if (!(fileSizeInbytes > 0)) 
            {
                throw new ArgumentOutOfRangeException(nameof(fileSizeInbytes), "FileSize cannot be less than zero");
            }

            Id = Guid.NewGuid();
            BookId = book.Id;
            Format = format;
            OriginalFileName = originalFileName;
            StorageKey = storageKey;
            FileSizeInBytes = fileSizeInbytes;
            UploadedAt = DateTimeOffset.UtcNow;
        }
    }
}
