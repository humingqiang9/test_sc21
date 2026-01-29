`timescale 1ns / 1ps

module dff_test_rprmgomy;

    // Signals for D flip-flop
    reg d;
    reg clk;
    reg rst;
    wire q;
    wire q_bar;

    // DUT instantiation
    dff dff_uut (
        .d(d),
        .clk(clk),
        .rst(rst),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        // Initialize signals
        d = 0;
        clk = 0;
        rst = 1;

        // Release reset
        #10 rst = 0;

        // Test data transmission
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 1;
        #10 d = 0;

        // Test reset
        #10 rst = 1;
        #10 rst = 0;

        // Final test
        #10 d = 1;
        #50 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0tns D=%b CLK=%b RST=%b Q=%b Q_bar=%b", 
                 $time, d, clk, rst, q, q_bar);
    end

endmodule

// D Flip-Flop module (assumed implementation)
module dff (
    input d,
    input clk,
    input rst,
    output q,
    output q_bar
);

    reg _q;

    assign q = _q;
    assign q_bar = ~_q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            _q <= 0;
        else
            _q <= d;
    end

endmodule
