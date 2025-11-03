// Testbench for D Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Testbench signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Display initial values
        $display("Time\tReset\tD\tQ\tQ_bar");
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Release reset after 10ns
        #10 reset = 0;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test data input changes
        #10 d = 1;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        #10 d = 0;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        #10 d = 1;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test reset functionality
        #10 reset = 1;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        #10 reset = 0;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // More data tests
        #10 d = 0;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        #20 $finish;  // End simulation after 20ns
    end

    // Dump file for waveform viewing
    initial begin
        $dumpfile("flipflop_testbench.vcd");
        $dumpvars(0, d_flipflop_tb);
    end

endmodule