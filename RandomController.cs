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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Message = "Hello from Random Controller!",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Value = $"Random value for ID {id}",
                RandomNumber = new Random().Next(1, 1000)
            };
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            var response = new { 
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow,
                Processed = true
            };
            return Ok(response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            var response = new { 
                Message = $"Updated resource with ID {id}",
                Id = id,
                Updated = true
            };
            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var response = new { 
                Message = $"Resource with ID {id} has been deleted",
                Id = id,
                Deleted = true
            };
            return Ok(response);
        }
    }
}