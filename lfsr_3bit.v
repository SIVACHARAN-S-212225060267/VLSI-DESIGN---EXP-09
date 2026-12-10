`timescale 1ns/1ps
// Ex 09 - 3-bit LFSR, polynomial x^3 + x^2 + 1 (feedback = Q0 XOR Q2)
// Maximal length : 2^3 - 1 = 7 states. The all-zero state is a lock-up state,
// so the register is always reset to the non-zero seed 3'b001.
module lfsr_3bit (
    input            clk,
    input            rst,        // asynchronous, active high
    output reg [2:0] q
);
    wire feedback = q[0] ^ q[2];

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 3'b001;                 // non-zero seed
        else
            q <= {q[1], q[0], feedback}; // q2<=q1, q1<=q0, q0<=feedback
    end
endmodule
