import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.UUID;

public class NetworkRequestJava {
    
    public static void makeNetworkRequestAndSaveToFile() {
        try {
            // 创建HTTP客户端
            HttpClient client = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(10))
                .build();
            
            // 创建HTTP请求
            HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create("https://httpbin.org/get"))
                .timeout(Duration.ofSeconds(30))
                .header("User-Agent", "Java Network Request Example")
                .GET()
                .build();
            
            // 发起请求
            HttpResponse<String> response = client.send(request, 
                HttpResponse.BodyHandlers.ofString());
            
            String responseBody = response.body();
            
            // 生成随机文件名
            String randomFileName = "RandomFile_" + UUID.randomUUID().toString() + ".kt";
            File file = new File(randomFileName);
            
            // 创建包含网络请求结果的Kotlin代码
            String ktContent = "// Generated file: " + randomFileName + "\n" +
                "// Network request result saved at: " + new java.util.Date() + "\n" +
                "\n" +
                "object NetworkResult {\n" +
                "    val response = \"\"\"\n" +
                "        " + responseBody.replace("\"", "\\\"") + "\n" +
                "    \"\"\".trimIndent()\n" +
                "    \n" +
                "    fun printResponse() {\n" +
                "        println(\"Network Response:\")\n" +
                "        println(response)\n" +
                "    }\n" +
                "}\n" +
                "\n" +
                "fun main() {\n" +
                "    NetworkResult.printResponse()\n" +
                "}";
            
            // 将内容写入文件
            java.nio.file.Files.write(file.toPath(), ktContent.getBytes());
            
            System.out.println("Network request completed and saved to: " + randomFileName);
            System.out.println("Response length: " + responseBody.length() + " characters");
            System.out.println("Response status: " + response.statusCode());
            
        } catch (IOException | InterruptedException e) {
            System.out.println("Error during network request: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    public static void main(String[] args) {
        makeNetworkRequestAndSaveToFile();
        System.out.println("Program completed.");
    }
}