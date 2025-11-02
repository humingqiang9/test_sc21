using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new[]
            {
                new { Id = 1, Name = "Random Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Random Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Random Item 3", Value = new Random().Next(1, 100) }
            };
            
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var randomValue = new { Id = id, Name = $"Random Item {id}", Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Create([FromBody] object item)
        {
            // In a real application, you would validate and process the input
            _logger.LogInformation("Creating a new random item");
            return CreatedAtAction(nameof(GetById), new { id = new Random().Next(100, 1000) }, item);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] object item)
        {
            _logger.LogInformation($"Updating random item with ID: {id}");
            // In a real application, you would update the actual item
            return Ok(item);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting random item with ID: {id}");
            // In a real application, you would delete the actual item
            return NoContent();
        }
    }
}