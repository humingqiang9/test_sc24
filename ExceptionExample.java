import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção de divisão por zero
            int a = 10;
            int b = 0;
            int result = a / b; // Isso lançará uma ArithmeticException
            
            System.out.println("Resultado: " + result);
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            Random random = new Random();
            String fileName = "arquivo_" + random.nextInt(10000) + ".txt";
            
            // Salvando a mensagem da exceção em um arquivo
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Uma exceção ocorreu: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar o arquivo: " + ioException.getMessage());
            }
        }
    }
}