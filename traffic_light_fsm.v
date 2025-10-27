// Traffic Light Controller using Finite State Machine
// Designed with Verilog HDL

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] ns_light, // North-South traffic light (R=3'b100, Y=3'b010, G=3'b001)
    output reg [2:0] ew_light  // East-West traffic light (R=3'b100, Y=3'b010, G=3'b001)
);

    // Define states for the FSM
    parameter IDLE      = 3'b000,
              NS_GREEN  = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN  = 3'b011,
              EW_YELLOW = 3'b100;

    // Internal signals
    reg [2:0] current_state, next_state;
    reg [23:0] counter;  // 24-bit counter for timing (can count up to ~16M)
    parameter NS_GREEN_TIME  = 24'd5000000;  // 5 seconds at 1MHz clock
    parameter YELLOW_TIME    = 24'd2000000;  // 2 seconds at 1MHz clock
    parameter EW_GREEN_TIME  = 24'd5000000;  // 5 seconds at 1MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Counter for timing
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 24'd0;
        else if (current_state == next_state)  // Stay in current state
            counter <= counter + 1'b1;
        else  // State transition, reset counter
            counter <= 24'd0;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE:       next_state = NS_GREEN;
            NS_GREEN:   
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:  
                if (counter >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:   
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:  
                if (counter >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            default:    next_state = IDLE;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b100;  // EW Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green
                ew_light = 3'b100;  // EW Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow
                ew_light = 3'b100;  // EW Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b001;  // EW Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b010;  // EW Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS Red (safe state)
                ew_light = 3'b100;  // EW Red (safe state)
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1MHz clock (1us period)
    end

    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light, NS_Color, EW_Color");
        $monitor("%0t, %b, %b, %s, %s", 
                 $time, 
                 ns_light, 
                 ew_light,
                 ns_light == 3'b100 ? "RED" : 
                 ns_light == 3'b010 ? "YELLOW" : 
                 ns_light == 3'b001 ? "GREEN" : "UNKNOWN",
                 ew_light == 3'b100 ? "RED" : 
                 ew_light == 3'b010 ? "YELLOW" : 
                 ew_light == 3'b001 ? "GREEN" : "UNKNOWN");

        reset = 1;
        #1000;
        reset = 0;
        
        #15000000;  // Run for ~15 seconds
        $finish;
    end

endmodule