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

        var app = builder.Build();

        app.UseHttpsRedirection();

        app.MapControllers();

        app.Run();
    }
}