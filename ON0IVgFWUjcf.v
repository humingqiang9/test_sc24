// Testbench for D Flip-Flop
module d_flipflop_tb;

// Inputs
reg clk;
reg reset;
reg d;

// Outputs
wire q;
wire q_bar;

// Instantiate the D Flip-Flop module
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
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input values
    #10;
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    
    // Test reset again
    reset = 1;
    #10;
    reset = 0;
    
    // More tests
    d = 1;
    #20;
    d = 0;
    #20;
    
    // End simulation
    #20;
    $display("Simulation finished");
    $finish;
end

// Monitor outputs
initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", $time, reset, d, q, q_bar);
end

endmodule