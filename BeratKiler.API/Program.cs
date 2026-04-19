using Microsoft.EntityFrameworkCore;
using BeratKiler.API.Models;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddControllers();

// 1. Veri Tabaný Baðlantýmýz
builder.Services.AddDbContext<BeratliKilerDBContext>(options =>
    options.UseSqlServer("Server=.\\SQLEXPRESS;Database=BeratliKilerDB;Trusted_Connection=True;TrustServerCertificate=True;"));

// 2. CORS Ayarý (Yeni Eklenen Kýsým) - Dýþarýdan gelecek isteklere izin veriyoruz
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
        policy.AllowAnyOrigin()
              .AllowAnyMethod()
              .AllowAnyHeader());
});

// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

// 3. CORS'u Aktif Etme (Yeni Eklenen Kýsým - Mutlaka UseAuthorization'dan önce olmalý!)
app.UseCors("AllowAll");

app.UseAuthorization();

app.MapControllers();

app.Run();