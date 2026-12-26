using ElasticBooks.Application.Books;
using ElasticBooks.Application.Search;
using Microsoft.AspNetCore.Mvc;

namespace ElasticBooks.API.Endpoints
{

        public static class BookEndpoints
        {
            public static IEndpointRouteBuilder MapBookEndpoints(this IEndpointRouteBuilder app)
            {
                
                var books = app.MapGroup("/api/books").WithTags("Books");

                books.MapGet("/search", async (
                    string? text, string? author, string? category, string? format,
                    IBookService service, CancellationToken ct,
                    int page = 1, int pageSize = 10) =>
                {
                    var query = new BookSearchQuery(text, author, category, format, page, pageSize);
                    return Results.Ok(await service.SearchAsync(query, ct));
                });

                books.MapGet("/{id:guid}", async (Guid id, IBookService service, CancellationToken ct) =>
                    Results.Ok(await service.GetByIdAsync(id, ct)));

                books.MapGet("/{id:guid}/files/{fileId:guid}", async (
                    Guid id, Guid fileId, IBookService service, CancellationToken ct) =>
                {
                    var download = await service.DownloadFileAsync(id, fileId, ct);
                    return Results.File(download.Content, download.ContentType, download.FileName);
                });

                var owner = app.MapGroup("/api/owner/books").WithTags("Owner");

                owner.MapPost("/", async (SaveBookRequest request, IBookService service, CancellationToken ct) =>
                {
                    var book = await service.CreateAsync(request, ct);
                    return Results.Created($"/api/books/{book.Id}", book);
                });

                owner.MapPut("/{id:guid}", async (
                    Guid id, SaveBookRequest request, IBookService service, CancellationToken ct) =>
                    Results.Ok(await service.UpdateAsync(id, request, ct)));

                owner.MapDelete("/{id:guid}", async (Guid id, IBookService service, CancellationToken ct) =>
                {
                    await service.DeleteAsync(id, ct);
                    return Results.NoContent();
                });

                owner.MapPost("/{id:guid}/files", async (
                    Guid id, IFormFile file, IBookService service, CancellationToken ct) =>
                {
                    await using var stream = file.OpenReadStream();
                    var result = await service.UploadFileAsync(id, stream, file.FileName, file.Length, ct);
                    return Results.Ok(result);
                }).DisableAntiforgery()
                  .WithMetadata(new RequestSizeLimitAttribute(100_000_000));

                owner.MapPost("/reindex", async (IBookService service, CancellationToken ct) =>
                {
                    await service.ReIndexAllAsync(ct);
                    return Results.NoContent();
                });

                return app;
            }
        }
    }
