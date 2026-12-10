// Ex 09 - 3-bit Fibonacci LFSR, feedback = q[0] XOR q[2]
// Seed 001 on reset; cycles through all 7 non-zero states.
module lfsr_3bit (
    input  wire       clk,
    input  wire       rst,
    output reg  [2:0] q
);

wire feedback;

// XOR feedback from dff0 and dff2
assign feedback = q[0] ^ q[2];

// Three D flip-flops
always @(posedge clk or posedge rst)
begin
    if (rst)
        q <= 3'b001;          // non-zero seed avoids the lock-up state
    else begin
        q[0] <= feedback;
        q[1] <= q[0];
        q[2] <= q[1];
    end
end

endmodule
