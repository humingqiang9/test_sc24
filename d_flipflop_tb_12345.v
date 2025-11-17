// Testbench for D-FlipFlop
module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D-FlipFlop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize inputs
        reset = 1;
        d = 0;
        
        // Display header
        $display("Time\tReset\tD\tQ\tQ_bar");
        $monitor("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Apply test cases
        #10;  // Wait for initial reset
        
        // Release reset
        reset = 0;
        #10;
        
        // Test data input = 0
        d = 0;
        #20;
        
        // Test data input = 1
        d = 1;
        #20;
        
        // Test data input = 0 again
        d = 0;
        #20;
        
        // Test reset
        reset = 1;
        #10;
        
        // Release reset and test with different input
        reset = 0;
        d = 1;
        #20;
        
        // Finish simulation
        #10;
        $finish;
    end

endmodule