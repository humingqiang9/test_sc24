module d_ff_test;

    reg clk, rst, d;
    wire q, q_bar;
    
    // Тестируемый модуль D-триггера
    d_ff dut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Генерация тактового сигнала
    always #5 clk = ~clk;
    
    initial begin
        // Инициализация
        clk = 0;
        rst = 1;
        d = 0;
        
        $display("Time | CLK | RST | D   | Q   | Q_bar");
        $display("------------------------------------");
        
        // Ожидание сброса
        #20 rst = 0;
        
        // Проверка установки в 0 при сбросе
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        
        // Установка входа в 1
        #10 d = 1;
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        
        // Срабатывание по фронту такта - Q должен стать 1
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        
        // Изменение входа на 0
        #10 d = 0;
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        
        // Срабатывание по фронту такта - Q должен стать 0
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        #10 $display("%t   | %b   | %b   | %b   | %b   | %b", $time, clk, rst, d, q, q_bar);
        
        // Завершение тестирования
        #20 $display("\nTest completed at time %t", $time);
        $finish;
    end
    
endmodule

// Модель D-триггера для тестирования
module d_ff (
    input clk,
    input rst,
    input d,
    output reg q,
    output reg q_bar
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 0;
            q_bar <= 1;
        end else begin
            q <= d;
            q_bar <= ~d;
        end
    end

endmodule
