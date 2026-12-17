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
     * Returns a list of all character names in the database
     */
    [HttpGet("list")]
    public ActionResult GetCharacters()
    {
        var Name = _swgohDb.characters
            .Select(b => b.Name);

        return Ok(Name);
    }

    /*
     * Returns basic data for the selected character
     */
    [HttpGet("{character}")]
    public ActionResult GetCharacterData(
        [FromRoute] string character)
    {
        var characterData = _swgohDb.characters
            .Where(c => c.Name == character);

        return Ok(characterData);
    }

    /*
     * Returns all users's current level, star, gear, and relic data for the selected character
     */
    [HttpGet("{character}/user-data")]
    public ActionResult GetUserCharacterData()
    {
        var Name = _swgohDb.characters
            .Select(b => b.Name);

        return Ok(Name);
    }
}

