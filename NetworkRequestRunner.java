import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.Random;

public class NetworkRequestRunner {
    public static void main(String[] args) {
        try {
            // 创建HTTP客户端
            HttpClient client = HttpClient.newBuilder()
                    .connectTimeout(Duration.ofSeconds(10))
                    .build();
            
            // 创建HTTP请求
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://httpbin.org/get"))
                    .timeout(Duration.ofSeconds(10))
                    .header("Accept", "application/json")
                    .GET()
                    .build();
            
            // 发送请求并获取响应
            HttpResponse<String> response = client.send(request, 
                    HttpResponse.BodyHandlers.ofString());
            
            // 构建结果字符串
            String result = "网络请求结果:\n状态码: " + response.statusCode() + 
                          "\n响应体: " + response.body() + 
                          "\n时间戳: " + new java.util.Date();
            
            // 生成随机文件名
            String randomFileName = generateRandomFileName();
            String filePath = "/workspace/" + randomFileName;
            
            // 将结果保存到随机命名的.kt文件中
            File file = new File(filePath);
            java.nio.file.Files.write(file.toPath(), result.getBytes());
            
            System.out.println("网络请求完成，结果已保存到: " + filePath);
        } catch (IOException | InterruptedException e) {
            System.err.println("网络请求失败: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    private static String generateRandomFileName() {
        Random random = new Random();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 10; i++) {
            sb.append((char) ('a' + random.nextInt(26)));
        }
        return sb.toString() + ".kt";
    }
}