// Testbench for D Flip-Flop
module dff_testbench;
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q, q_not;
  
  // Instantiate the D Flip-Flop (assuming module name is d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_not(q_not)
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
    
    // Reset the flip-flop
    #10;
    reset = 0;
    
    // Test different input values
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    
    // Additional reset test
    reset = 1;
    #10;
    reset = 0;
    #10;
    
    // Finish simulation
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_NOT: %b", 
             $time, clk, reset, d, q, q_not);
  end

endmodule