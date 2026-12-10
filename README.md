# Ex No: 09 - Design and Simulation of a 3-bit Linear Feedback Shift Register (LFSR) for Pseudo-Random Test Pattern Generation Using Verilog

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and simulate a **3-bit LFSR** using **Verilog HDL** and verify its functionality using **Synopsys VCS**.

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS** (for Verilog HDL compilation and simulation)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**

## Circuit Diagram of 3-bit LFSR
<img width="199" height="105" alt="3-bit LFSR" src="https://github.com/user-attachments/assets/bd538de4-dd64-4261-805e-418ba670ac4e" />

## Procedure
### 1. Writing Verilog Code
- Create a new Verilog module for a 3-bit Linear Feedback Shift Register (LFSR).
- Implement a 3-bit shift register with XOR-based feedback logic using the appropriate feedback taps.
- Define input ports (clk, rst) and output port (q[2:0]).
- Initialize the LFSR with a non-zero seed value to avoid the locked state.
- Implement the shift operation on every active clock edge to generate a pseudo-random sequence of 3-bit binary values.

### Simulation Procedure Using Synopsys VCS
1. Launch the Linux terminal and navigate to the working project directory.
2. Create a Verilog HDL design file and write the required module code.
3. Create a Verilog testbench to provide input stimuli and verify the functionality of the design.
4. Compile the Verilog design and testbench using the Synopsys VCS simulator:
   `vcs -full64 -debug_access+all <design>.v <testbench>.v`
5. Check for compilation errors and rectify them, if any.
6. Execute the generated simulation executable: `./simv`
7. Observe the simulation results in the terminal using system tasks such as `$display` and `$monitor`.
8. Generate waveform data using `$dumpfile` and `$dumpvars`, and view `wave.vcd` in a waveform viewer.
9. Verify the simulated outputs against the expected results.

## Verilog Code for 3-Bit LFSR  ([`src/lfsr_3bit.v`](src/lfsr_3bit.v))
```verilog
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
```

## Verilog Testbench Code for 3-Bit LFSR  ([`tb/tb_lfsr_3bit.v`](tb/tb_lfsr_3bit.v))
```verilog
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
```

## Truth Table for 3-Bit LFSR
<img width="426" height="266" alt="LFSR truth table" src="https://github.com/user-attachments/assets/46fad997-e162-429f-bb57-fb5811507116" />

| Clock | Q2 Q1 Q0 | Feedback (Q0 ⊕ Q2) |
|:---:|:---:|:---:|
| Reset | 001 | 1 |
| 1 | 011 | 1 |
| 2 | 111 | 0 |
| 3 | 110 | 1 |
| 4 | 101 | 0 |
| 5 | 010 | 0 |
| 6 | 100 | 1 |
| 7 | 001 | 1 (sequence repeats) |

## Simulation Results
### Terminal Output ([`sim/simulation_output.txt`](sim/simulation_output.txt))
```
Time=0 | Reset=1 | Q2Q1Q0=001
Time=10000 | Reset=0 | Q2Q1Q0=001
Time=15000 | Reset=0 | Q2Q1Q0=011
Time=25000 | Reset=0 | Q2Q1Q0=111
Time=35000 | Reset=0 | Q2Q1Q0=110
Time=45000 | Reset=0 | Q2Q1Q0=101
Time=55000 | Reset=0 | Q2Q1Q0=010
Time=65000 | Reset=0 | Q2Q1Q0=100
Time=75000 | Reset=0 | Q2Q1Q0=001
Time=85000 | Reset=0 | Q2Q1Q0=011
$finish called from file "tb_lfsr_3bit.v" at time 86 ns
```
### Simulation Waveform
![LFSR waveform](waveform.svg)

## Repository Structure
```
.
├── README.md
├── src/            Verilog design
├── tb/             Verilog testbench
├── sim/            simulation terminal output
├── waveform.svg    simulated waveform
```

## Results
1. Successfully designed the 3-bit LFSR using Verilog HDL.
2. Simulated the design using Synopsys VCS and verified the output.
3. The LFSR generated all 7 non-zero states (001 → 011 → 111 → 110 → 101 → 010 → 100) before repeating, giving a maximal-length pseudo-random test pattern sequence.
