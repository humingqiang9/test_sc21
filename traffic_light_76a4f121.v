// Traffic Light Controller using Finite State Machine
// Designed for a simple traffic light system with pedestrian crossing
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    typedef enum reg [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011,  // North-South Red, East-West Yellow
        ALL_RED   = 3'b100   // All lights Red (safety state)
    } state_t;
    
    state_t current_state, next_state;
    
    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter NS_GREEN_TIME = 24'd5000000;  // Time for NS Green (adjust as needed)
    parameter YELLOW_TIME   = 24'd1000000;  // Time for Yellow (adjust as needed)
    parameter EW_GREEN_TIME = 24'd5000000;  // Time for EW Green (adjust as needed)
    parameter ALL_RED_TIME  = 24'd500000;   // Time for All Red (adjust as needed)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end
        else begin
            if (counter < 24'd1) begin
                current_state <= next_state;
                counter <= 24'd0;
            end
            else begin
                counter <= counter - 24'd1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                if (pedestrian_request || counter == 24'd0) begin
                    next_state = NS_YELLOW;
                    counter = YELLOW_TIME;
                end
                else begin
                    next_state = NS_GREEN;
                end
            end
            
            NS_YELLOW: begin
                if (counter == 24'd0) begin
                    next_state = EW_GREEN;
                    counter = EW_GREEN_TIME;
                end
                else begin
                    next_state = NS_YELLOW;
                end
            end
            
            EW_GREEN: begin
                if (pedestrian_request || counter == 24'd0) begin
                    next_state = EW_YELLOW;
                    counter = YELLOW_TIME;
                end
                else begin
                    next_state = EW_GREEN;
                end
            end
            
            EW_YELLOW: begin
                if (counter == 24'd0) begin
                    next_state = NS_GREEN;
                    counter = NS_GREEN_TIME;
                end
                else begin
                    next_state = EW_YELLOW;
                end
            end
            
            default: begin  // ALL_RED state - safety fallback
                next_state = NS_GREEN;
                counter = NS_GREEN_TIME;
            end
        endcase
    end
    
    // Output logic - light control
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green ON
                ew_light = 3'b100;  // EW Red ON
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow ON
                ew_light = 3'b100;  // EW Red ON
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b001;  // EW Green ON
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b010;  // EW Yellow ON
            end
            default: begin  // ALL_RED
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b100;  // EW Red ON
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian_request;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian_request = 0;
        #20;
        reset = 0;
        
        // Wait for normal operation
        #1000;
        
        // Test pedestrian request
        pedestrian_request = 1;
        #10;
        pedestrian_request = 0;
        
        // Continue simulation
        #8000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS: R=%b Y=%b G=%b | EW: R=%b Y=%b G=%b | State: %s", 
                 $time, 
                 ns_light[2], ns_light[1], ns_light[0],
                 ew_light[2], ew_light[1], ew_light[0],
                 uut.current_state.name());
    end
    
endmodule