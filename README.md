# VLSI-DESIGN-EXP-09

# Ex No: 09 - Design and Simulation of a 3-bit Linear Feedback Shift Register (LFSR) for Pseudo-Random Test Pattern Generation Using Verilog

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and simulate a **3-bit LFSR** using Verilog HDL and verify its pseudo-random sequence using Synopsys VCS.

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS** – Verilog HDL compilation and simulation.
### Hardware Requirements
- Minimum **4 GB RAM** and a multi-core processor.
### Cross-check used for the results in this repository
- Icarus Verilog 12 (`iverilog -g2012`, `vvp`) – the same code compiles with VCS without changes.

## Design
Three D flip-flops form a shift register; the feedback is `Q0 XOR Q2` (polynomial x³ + x² + 1) and is fed to Q0. The register is reset to the non-zero seed `001` because the all-zero state is a lock-up state. The sequence has the maximal length 2³ − 1 = 7.

## State sequence (truth table)
| Clock | Q2 Q1 Q0 | Decimal |
|---|---|---|
| 0 (seed) | 001 | 1 |
| 1 | 011 | 3 |
| 2 | 111 | 7 |
| 3 | 110 | 6 |
| 4 | 101 | 5 |
| 5 | 010 | 2 |
| 6 | 100 | 4 |
| 7 | 001 | 1 (repeats) |

## Simulation Procedure (Synopsys VCS)
1. Open a Linux terminal and go to the project directory.
2. Create the design file and the testbench file.
3. Compile: `vcs -full64 -sverilog lfsr_3bit.v tb_lfsr_3bit.v -o simv`
4. Run: `./simv` and observe the results printed by `$display` / `$monitor`.
5. Waveforms are written to `wave.vcd` (`$dumpfile` / `$dumpvars`); open them with DVE / Verdi (or GTKWave).
6. Cross-check command used here: `iverilog -g2012 -o sim lfsr_3bit.v tb_lfsr_3bit.v && vvp sim`

## Verilog Code
### `lfsr_3bit.v`
```verilog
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
```

### `tb_lfsr_3bit.v`
```verilog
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
```

## Debugging notes (changes compared with the lab-manual code)
- Reset made asynchronous with a single vector assignment `q <= {q[1], q[0], feedback}`.
- Testbench now compares against the expected sequence and runs two full periods (14 clocks) to prove the repetition after 7 clocks.

## Circuit Diagram and Truth Table

### Circuit Diagram of 3-bit LFSR
<img width="199" height="105" alt="LFSR Circuit" src="https://github.com/user-attachments/assets/bd538de4-dd64-4261-805e-418ba670ac4e" />

### Truth Table
<img width="426" height="266" alt="Truth Table" src="https://github.com/user-attachments/assets/46fad997-e162-429f-bb57-fb5811507116" />

## Simulation Output
```
VCD info: dumpfile wave.vcd opened for output.
Time=  0 ns | Reset=1 | Q2Q1Q0=001 (1)
Time= 12 ns | Reset=0 | Q2Q1Q0=001 (1)
Time= 15 ns | Reset=0 | Q2Q1Q0=011 (3)
Time= 25 ns | Reset=0 | Q2Q1Q0=111 (7)
Time= 35 ns | Reset=0 | Q2Q1Q0=110 (6)
Time= 45 ns | Reset=0 | Q2Q1Q0=101 (5)
Time= 55 ns | Reset=0 | Q2Q1Q0=010 (2)
Time= 65 ns | Reset=0 | Q2Q1Q0=100 (4)
Time= 75 ns | Reset=0 | Q2Q1Q0=001 (1)
Time= 85 ns | Reset=0 | Q2Q1Q0=011 (3)
Time= 95 ns | Reset=0 | Q2Q1Q0=111 (7)
Time=105 ns | Reset=0 | Q2Q1Q0=110 (6)
Time=115 ns | Reset=0 | Q2Q1Q0=101 (5)
Time=125 ns | Reset=0 | Q2Q1Q0=010 (2)
Time=135 ns | Reset=0 | Q2Q1Q0=100 (4)
Time=145 ns | Reset=0 | Q2Q1Q0=001 (1)

Sequence 001 -> 011 -> 111 -> 110 -> 101 -> 010 -> 100 -> 001 (period 7) : PASS
tb_lfsr_3bit.v:35: $finish called at 146000 (1ps)
```

## Simulation Waveform

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`wave.vcd`, Icarus Verilog).*

`wave.vcd` is included in this repository (open with DVE / Verdi / GTKWave).

## Results
1. Designed a 3-bit LFSR in Verilog HDL.
2. The simulation shows the maximal-length 7-state sequence 1 → 3 → 7 → 6 → 5 → 2 → 4 → 1 and it repeats correctly (self-check PASS).
