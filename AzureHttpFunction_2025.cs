using System.IO;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.WebJobs;
using Microsoft.Azure.WebJobs.Extensions.Http;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;

namespace MyCompany.Functions
{
    public static class AzureHttpFunction_2025
    {
        [FunctionName("AzureHttpFunction_2025")]
        public static async Task<IActionResult> Run(
            [HttpTrigger(AuthorizationLevel.Anonymous, "get", "post", "put", "delete", Route = null)] HttpRequest req,
            ILogger log)
        {
            log.LogInformation("Azure HTTP trigger function executed.");

            string name = req.Query["name"];
            string action = req.Query["action"];

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic data = Newtonsoft.Json.JsonConvert.DeserializeObject(requestBody);
            if (name == null)
            {
                name = data?.name;
            }
            if (action == null)
            {
                action = data?.action;
            }

            string responseMessage = string.IsNullOrEmpty(name)
                ? "Welcome to the Azure Function! Please provide a name parameter."
                : $"Hello {name}! Action: {(string.IsNullOrEmpty(action) ? "none specified" : action)}";

            return new OkObjectResult(responseMessage);
        }
    }
}