`timescale 1ns/1ps
module tb_lfsr_3bit;
    reg        clk, rst;
    wire [2:0] q;
    reg  [2:0] expected [0:6];
    integer    i, errors;

    lfsr_3bit uut (.clk(clk), .rst(rst), .q(q));

    initial clk = 0;
    always #5 clk = ~clk;                     // 10 ns clock

    initial begin
        // expected maximal-length sequence starting from seed 001
        expected[0] = 3'b001; expected[1] = 3'b011; expected[2] = 3'b111; expected[3] = 3'b110;
        expected[4] = 3'b101; expected[5] = 3'b010; expected[6] = 3'b100;
        errors = 0;
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_lfsr_3bit);
        $timeformat(-9, 0, " ns", 6);
        $monitor("Time=%t | Reset=%b | Q2Q1Q0=%b (%0d)", $time, rst, q, q);

        rst = 1; #12;                         // reset -> seed 001
        rst = 0;
        // check two full periods (14 clock cycles) : sequence must repeat after 7 clocks
        for (i = 0; i < 14; i = i + 1) begin
            if (q !== expected[i % 7]) begin
                errors = errors + 1;
                $display("ERROR at step %0d : got %b expected %b", i, q, expected[i % 7]);
            end
            @(posedge clk); #1;
        end
        $display("\nSequence 001 -> 011 -> 111 -> 110 -> 101 -> 010 -> 100 -> 001 (period 7) : %s",
                 (errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
