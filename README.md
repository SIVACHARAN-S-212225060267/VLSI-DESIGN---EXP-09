# VLSI-DESIGN---EXP-09

# Ex No: 09 - Design and Simulation of a 3-bit Linear Feedback Shift Register (LFSR) for Pseudo-Random Test Pattern Generation Using Verilog

## Aim
The aim is to design and simulate a **3-bit LFSR** using **Verilog HDL** and verify its functionality using **Synopsys VCS** for simulation.

---

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS (for Verilog HDL compilation and simulation)** 
### Hardware Requirements
- Minimum **4GB RAM** and a **multi-core processor**

---
## Circuit Diagram of 3bit LFSR

<img width="199" height="105" alt="image" src="https://github.com/user-attachments/assets/bd538de4-dd64-4261-805e-418ba670ac4e" />



## Procedure

### 1. Writing Verilog Code:
- Create a new Verilog module for a 3-bit Linear Feedback Shift Register (LFSR).
- Implement a 3-bit shift register with XOR-based feedback logic using the appropriate feedback taps.
- Define input ports (clk, reset) and output port (Q[2:0]).
- Initialize the LFSR with a non-zero seed value to avoid the locked state.
- Implement the shift operation on every active clock edge to generate a pseudo-random sequence of 3-bit binary values.

### 2. Simulation Procedure Using Synopsys VCS:

1. Launch the Linux terminal and navigate to the working project directory.
2. Create a Verilog HDL design file and write the required module code.
3. Create a Verilog testbench to provide input stimuli and verify the functionality of the design.
4. Compile the Verilog design and testbench using the Synopsys VCS simulator.
5. Check for compilation errors and rectify them, if any.
6. Execute the generated simulation executable to perform the simulation.
7. Observe the simulation results in the terminal using appropriate system tasks such as $display and $monitor.
8. Generate waveform data using $dumpfile and $dumpvars, if required and supported by the simulation setup.
9. Verify the simulated outputs against the expected results.

---

## Verilog Code for 3-Bit LFSR
```verilog

module lfsr_3bit (
    input wire clk,
    input wire rst,
    output reg [2:0] q
);

wire feedback;

// XOR feedback from dff0 and dff2
assign feedback = q[0] ^ q[2];

// Three D flip-flops
always @(posedge clk or posedge rst)
begin
    if (rst)
        q <= 3'b001;
    else begin
        q[0] <= feedback;
        q[1] <= q[0];
        q[2] <= q[1];
    end
end

endmodule


```
## Verilog Testbench Code for 3-Bit LFSR
```verilog
module tb_lfsr_3bit;

reg clk;
reg rst;
wire [2:0] q;

integer i;

// DUT instantiation
lfsr_3bit uut (
    .clk(clk),
    .rst(rst),
    .q(q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin

    $monitor("Time=%0t | Reset=%b | Q2Q1Q0=%b",
              $time, rst, q);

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

<img width="426" height="266" alt="image" src="https://github.com/user-attachments/assets/46fad997-e162-429f-bb57-fb5811507116" />



## Simulation Results

### Simulation Waveforms
//Attach simulation waveform here



## Results
Successfully designed the 3 bit LFSR using Verilog HDL.
Simulated the design using Synopsys VCS and verified the output.
Observed correct addition functionality for all test cases.

