using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class DataController : ControllerBase
    {
        private readonly ILogger<DataController> _logger;

        public DataController(ILogger<DataController> logger)
        {
            _logger = logger;
        }

        // GET: api/data
        [HttpGet]
        public IActionResult Get()
        {
            var data = new { 
                Id = new Random().Next(1, 1000), 
                Name = "Sample Data",
                Status = "Active",
                CreatedAt = DateTime.UtcNow 
            };
            
            return Ok(data);
        }

        // GET: api/data/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var data = new { 
                Id = id, 
                Name = $"Data for ID {id}",
                Description = "This is sample data for the requested ID",
                IsActive = true,
                CreatedAt = DateTime.UtcNow 
            };
            
            return Ok(data);
        }

        // POST: api/data
        [HttpPost]
        public IActionResult Post([FromBody] DataInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new {
                InputName = input.Name,
                ProcessedData = $"Processed: {input.Name}",
                GeneratedId = new Random().Next(1, 10000),
                CreatedAt = DateTime.UtcNow
            };

            return Ok(result);
        }

        // PUT: api/data/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] DataInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new {
                Id = id,
                Name = input.Name,
                UpdatedData = $"Updated: {input.Name} for ID {id}",
                ModifiedAt = DateTime.UtcNow
            };

            return Ok(result);
        }

        // DELETE: api/data/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new {
                Id = id,
                Message = $"Data with ID {id} has been deleted",
                DeletedAt = DateTime.UtcNow
            };

            _logger.LogInformation($"Data with ID {id} was deleted");

            return Ok(result);
        }
    }

    public class DataInputModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
        public bool IsActive { get; set; } = true;
    }
}