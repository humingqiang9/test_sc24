using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class TestController83796bf37a392b30 : ControllerBase
    {
        private readonly ILogger<TestController83796bf37a392b30> _logger;

        public TestController83796bf37a392b30(ILogger<TestController83796bf37a392b30> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Test Item", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Name = $"Test Item {id}", 
                Value = new Random().NextDouble() 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("TestController83796bf37a392b30 Post method called");
            return CreatedAtAction(nameof(Get), new { id = new Random().Next(1, 100) }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation($"TestController83796bf37a392b30 Put method called for id: {id}");
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"TestController83796bf37a392b30 Delete method called for id: {id}");
            return NoContent();
        }
    }
}