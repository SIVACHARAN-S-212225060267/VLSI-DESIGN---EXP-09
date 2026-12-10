// Ex 09 - Testbench for the 3-bit LFSR
`timescale 1ns/1ps
module tb_lfsr_3bit;

reg        clk;
reg        rst;
wire [2:0] q;

integer i;

// DUT instantiation
lfsr_3bit uut (
    .clk(clk),
    .rst(rst),
    .q(q)
);

// Clock generation (10 ns period)
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin
    $monitor("Time=%0t | Reset=%b | Q2Q1Q0=%b", $time, rst, q);

    // Apply reset
    rst = 1;
    #10;
    rst = 0;

    // Observe 7 states
    for (i = 0; i < 7; i = i + 1) begin
        @(posedge clk);
        #1;
    end

    #10;
    $finish;
end

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_lfsr_3bit);
end

endmodule
