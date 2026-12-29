using Microsoft.AspNetCore.Mvc;

namespace HolaMundoApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class HolaController : ControllerBase
    {
        [HttpGet("hola")]
        public IActionResult Hola()
        {
            //return Ok("Hola Mundo");
            return null;
        }

        [HttpGet("holatu")]
        public IActionResult HolaTu()
        {
            return Ok("Hola Tu");
        }

        [HttpGet("{nombre}")]
        public IActionResult HolaNombre(string nombre)
        {
            return Ok($"Hola {nombre}");
        }

    }
}