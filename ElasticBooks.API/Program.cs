using ElasticBooks.API.Endpoints;
using ElasticBooks.API.Middleware;
using ElasticBooks.Application;
using ElasticBooks.Application.Books;
using ElasticBooks.Infrastructure;
using ElasticBooks.Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Microsoft.OpenApi;
using Scalar.AspNetCore;
using System.Text.Json.Serialization;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
// Learn more about configuring OpenAPI at https://aka.ms/aspnet/openapi
builder.Services.AddOpenApi();
builder.Services.AddApplication();
builder.Services.AddInfrastructure(builder.Configuration);
builder.Services.AddExceptionHandler<GlobalExceptionHandler>();
builder.Services.AddProblemDetails();

builder.Services.ConfigureHttpJsonOptions(o => o.SerializerOptions.Converters.Add(new JsonStringEnumConverter()));

var app = builder.Build();

app.UseExceptionHandler();
app.UseHttpsRedirection();
app.UseDefaultFiles();
app.UseStaticFiles();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
    app.MapScalarApiReference();

    using var scope = app.Services.CreateScope();
    var db = scope.ServiceProvider.GetRequiredService<ElasticBooksDbContext>();
    await db.Database.MigrateAsync();
}

app.MapBookEndpoints();

using (var Scope = app.Services.CreateScope()) 
{
    try
    {
        var service = Scope.ServiceProvider.GetRequiredService<IBookService>();
        await service.ReIndexAllAsync(CancellationToken.None);
    }
    catch (Exception ex) 
    {
        app.Logger.LogError(ex, "Could not rebuild the search index");
    }
}

    app.Run();

