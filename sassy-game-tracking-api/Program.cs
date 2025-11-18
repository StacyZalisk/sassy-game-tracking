using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using sassy_game_tracking_api.Data;
using System.Runtime.CompilerServices;

namespace sassyGameTracking;

public class Program
{
    public static void Main(string[] args)
    {

        var builder = WebApplication.CreateBuilder(args);

        builder.Services.AddControllers();
        builder.Services.AddCors(options =>
        {
            options.AddPolicy(name: "_allowLocalOrigins",
                builder =>
                {
                    builder.WithOrigins("http://localhost:5173");
                });
        });
        builder.Services.AddDbContext<SWGOHDbContext>(options =>
            options.UseNpgsql(builder.Configuration["ConnectionStrings:SWGOHConnection"]));

        var app = builder.Build();

        app.UseHttpsRedirection();

        app.MapControllers();

        app.Run();
    }
}