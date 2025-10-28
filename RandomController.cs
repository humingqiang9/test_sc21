using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        [HttpGet]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}")]
        public string Get(int id)
        {
            if (id >= 0 && id < Summaries.Length)
            {
                return Summaries[id];
            }
            return "Index out of range";
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            // In a real application, you would process the input
            return Ok($"Received: {value}");
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            // In a real application, you would update the resource
            return Ok($"Updated item {id} with value: {value}");
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would delete the resource
            return Ok($"Deleted item {id}");
        }
    }
}