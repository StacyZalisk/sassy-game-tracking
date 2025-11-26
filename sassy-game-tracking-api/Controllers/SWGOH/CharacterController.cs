using Microsoft.AspNetCore.Mvc;
using sassy_game_tracking_api.Data;

namespace sassyGameTracking.Controllers.SWGOH;

[ApiController]
[Route("swgoh/characters")]
public class CharacterController : ControllerBase
{
    private readonly SWGOHDbContext _swgohDb;
    public CharacterController(SWGOHDbContext dbContext)
    {
        _swgohDb = dbContext;
    }

    /* 
     * Returns basic character data for all characters in the DB
     */
    [HttpGet("/")]
    public ActionResult GetCharacters()
    {
        var name = _swgohDb.territory_battles
            .Where(b => b.id == 1)
            .Select(b => b.name);

        return Ok(name);
    }
}

