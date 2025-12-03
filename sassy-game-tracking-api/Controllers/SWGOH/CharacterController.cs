using Microsoft.AspNetCore.Mvc;
using SassyGameTracking.Data;

namespace SassyGameTracking.Controllers.SWGOH;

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
        var Name = _swgohDb.characters
            .Select(b => b.Name);

        return Ok(Name);
    }
}

