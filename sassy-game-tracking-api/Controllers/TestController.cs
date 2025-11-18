using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;
using sassy_game_tracking_api.Data;
using System.Net;

namespace sassyGameTracking.Controllers;

[ApiController]
[Route("test")]
public class TestController : ControllerBase
{
    private readonly SWGOHDbContext _swgohDb;
    public TestController(SWGOHDbContext dbContext)
    {
        _swgohDb = dbContext;
    }

    [HttpGet("hello")]
    public ActionResult Get()
    {
        return Ok("Hello there");
    }

    [HttpGet("swgoh")]
    public ActionResult SWGOH()
    {
        var name = _swgohDb.territory_battles
            .Where(b => b.id == 1)
            .Select(b => b.name);

        return Ok(name);
    }
}