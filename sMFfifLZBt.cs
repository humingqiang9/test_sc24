using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        // GET: api/randomlynamed
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // GET: api/randomlynamed/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Value = $"Random value for ID {id}",
                RandomNumber = new Random().Next(1, 1000),
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // POST: api/randomlynamed
        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new {
                InputValue = input.Value,
                ProcessedValue = $"Processed: {input.Value}",
                GeneratedId = new Random().Next(1, 10000),
                Timestamp = DateTime.UtcNow
            };

            return Ok(result);
        }

        // PUT: api/randomlynamed/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new {
                Id = id,
                InputValue = input.Value,
                UpdatedValue = $"Updated: {input.Value} for ID {id}",
                Timestamp = DateTime.UtcNow
            };

            return Ok(result);
        }

        // DELETE: api/randomlynamed/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new {
                Id = id,
                Message = $"Resource with ID {id} has been deleted",
                Timestamp = DateTime.UtcNow
            };

            _logger.LogInformation($"Resource with ID {id} was deleted");

            return Ok(result);
        }
    }

    public class RandomInputModel
    {
        public string? Value { get; set; }
        public int Number { get; set; }
    }
}