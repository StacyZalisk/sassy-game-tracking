using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;
using System.Net;

namespace sassyGameTracking.Controllers;

[ApiController]
[Route("test")]
public class TestController : ControllerBase
{

    [HttpGet("hello")]
    public ActionResult Get()
    {
        return Ok("Hello there");
    }
}